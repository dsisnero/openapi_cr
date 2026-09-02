module OpenApiGenerator
  module Codegen
    class MethodWriter
      def write(writer : LanguageWriter, meth : CodeDOM::CodeMethod, *, current_ns_name : String = "") : Nil
        if deprecation = meth.deprecation
          if deprecation.is_deprecated?
            message = deprecation.description.empty? ? "This method is deprecated." : deprecation.description
            writer.line(%(@[Deprecated("#{message}")]))
          end
        end
        if meth.documentation.description_available?
          meth.documentation.description_template.each_line { |line| writer.line("# #{line.strip}") }
        end
        if meth.documentation.external_documentation_available?
          label = meth.documentation.documentation_label.gsub(/\r?\n/, " ").strip
          if documentation_link = meth.documentation.documentation_link
            link = documentation_link.gsub(/\r?\n/, "").strip
            writer.line("# [#{label}](#{link})") unless label.empty? || link.empty?
          end
        end

        case meth.kind
        when CodeDOM::CodeMethodKind::QueryParametersMapper
          write_query_parameters_mapper(writer, meth)
        when CodeDOM::CodeMethodKind::RawUrlBuilder
          write_raw_url_builder(writer, meth, current_ns_name)
        else
          write_executor_method(writer, meth, current_ns_name)
          writer.blank_line
          write_request_info_method(writer, meth, current_ns_name)
        end
      end

      private def write_raw_url_builder(writer : LanguageWriter, meth : CodeDOM::CodeMethod, current_ns_name : String = "") : Nil
        parent_class = meth.parent
        return unless parent_class.is_a?(CodeDOM::CodeClass)

        param_name = meth.parameters.first?.try(&.name) || "raw_url"
        method_name = crystal_method_name(meth.name)
        class_name = if current_ns_name.empty?
                       parent_class.name
                     else
                       parent_class.name
                     end

        writer.start_block("def #{method_name}(#{param_name} : String) : #{class_name}")
        writer.line("raise ArgumentError.new(\"#{param_name} cannot be nil\") if #{param_name}.nil?")
        writer.line("#{class_name}.new(#{param_name}, @request_adapter)")
        writer.close_block("end")
      end

      private def write_query_parameters_mapper(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        parent_class = meth.parent
        return unless parent_class.is_a?(CodeDOM::CodeClass)

        params = build_simple_params(meth)
        method_name = crystal_method_name(meth.name)

        writer.start_block("private def self.#{method_name}(#{params}) : String")
        writer.start_block("case #{meth.parameters.first?.try(&.name) || "name"}")

        parent_class.properties.each do |prop|
          next if prop.kind != CodeDOM::CodePropertyKind::QueryParameter || prop.serialization_name.empty?
          next if prop.serialization_name == prop.name
          writer.line("when \"#{prop.serialization_name}\" then \"#{prop.name}\"")
        end

        writer.line("else #{meth.parameters.first?.try(&.name) || "name"}")
        writer.close_block("end")
        writer.close_block("end")
      end

      private def build_simple_params(meth : CodeDOM::CodeMethod) : String
        meth.parameters.map do |param|
          type_name = CrystalConventions.crystal_type(param.type.try(&.name))
          "#{param.name} : #{type_name}"
        end.join(", ")
      end

      def write_executor_only(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        write_executor_method(writer, meth)
      end

      private def write_executor_method(writer : LanguageWriter, meth : CodeDOM::CodeMethod, current_ns_name : String = "") : Nil
        params = build_params(meth, current_ns_name)
        return_type = build_return_type(meth, current_ns_name)
        method_name = crystal_method_name(meth.name)
        body_param = body_parameter_name(meth)

        signature = if params.empty?
                      "def #{method_name}(request_configuration : RequestConfiguration? = nil) : #{return_type}"
                    else
                      "def #{method_name}(#{params}, request_configuration : RequestConfiguration? = nil) : #{return_type}"
                    end

        writer.start_block(signature)

        if body_param
          writer.line("raise ArgumentError.new(\"#{body_param} cannot be nil\") if #{body_param}.nil?")
        end

        info_call = if body_param
                      "request_info = to_#{method_name}_request_information(#{body_param}, request_configuration)"
                    else
                      "request_info = to_#{method_name}_request_information(request_configuration)"
                    end
        writer.line(info_call)

        if rt = meth.return_type.as?(CodeDOM::CodeType)
          type_name = resolve_method_type(rt, current_ns_name)
        else
          type_name = "Success"
        end

        if meth.response_content_type == "application/octet-stream"
          error_args = build_error_mappings_arg(meth, current_ns_name)
          writer.line("@request_adapter.send_stream(request_info#{error_args})")
        elsif paging_prop = paging_next_link_property(meth)
          error_args = build_error_mappings_arg(meth, current_ns_name)
          paging_item_prop = paging_item_property(meth)
          writer.line("channel = @request_adapter.send(request_info, #{type_name}#{error_args})")
          writer.line("result = Channel(#{type_name}).new(1)")
          writer.line("spawn do")
          writer.line("  begin")
          writer.line("    if first_page = channel.receive?")
          writer.start_block("      while (nlink = first_page.#{paging_prop}) && !nlink.empty?")
          writer.line("        next_ri = RequestInfo.new(http_method: \"GET\", url_template: nlink, path_parameters: @path_parameters)")
          writer.line("        next_ri.add_header(\"Accept\", \"application/json\")")
          writer.line("        next_channel = @request_adapter.send(next_ri, #{type_name}#{error_args})")
          writer.line("        next_page = next_channel.receive?")
          writer.line("        break unless next_page")
          writer.line("        first_page.#{paging_item_prop}.try { |rv| next_page.#{paging_item_prop}.try { |nv| rv.concat(nv) } }")
          writer.line("        first_page.#{paging_prop} = next_page.#{paging_prop}")
          writer.close_block
          writer.line("      first_page.#{paging_prop} = nil")
          writer.line("      result.send(first_page)")
          writer.line("    else")
          writer.line("      result.close")
          writer.line("    end")
          writer.line("  rescue ex")
          writer.line("    result.close")
          writer.line("  end")
          writer.line("end")
          writer.line("result")
        elsif type_name == "Nil" || type_name == "Success"
          error_args = build_error_mappings_arg(meth, current_ns_name)
          writer.line("@request_adapter.send_no_content(request_info#{error_args})")
        elsif collection_element_type = collection_element_type(meth.return_type.as?(CodeDOM::CodeType), current_ns_name)
          error_args = build_error_mappings_arg(meth, current_ns_name)
          writer.line("@request_adapter.send_collection(request_info, #{collection_element_type}#{error_args})")
        else
          error_args = build_error_mappings_arg(meth, current_ns_name)
          writer.line("@request_adapter.send(request_info, #{type_name}#{error_args})")
        end
        writer.close_block
      end

      private def write_request_info_method(writer : LanguageWriter, meth : CodeDOM::CodeMethod, current_ns_name : String = "") : Nil
        method_name = crystal_method_name(meth.name)
        body_param = body_parameter(meth)

        sig_params = if body_param
                       type_name = resolve_parameter_type(body_param.type.as?(CodeDOM::CodeType), current_ns_name)
                       "#{body_param.name} : #{type_name}, request_configuration : RequestConfiguration?"
                     else
                       "request_configuration : RequestConfiguration?"
                     end
        signature = "private def to_#{method_name}_request_information(#{sig_params}) : RequestInfo"

        writer.start_block(signature)
        writer.line("request_info = RequestInfo.new(")
        writer.line("  http_method: \"#{http_method_for(meth)}\",")
        writer.line("  url_template: @url_template,")
        writer.line("  path_parameters: @path_parameters,")
        writer.line("  options: request_configuration.try(&.options) || [] of RequestOption")
        writer.line(")")

        writer.line("request_configuration.try(&.headers).try do |headers|")
        writer.line("  headers.each { |key, value| request_info.add_header(key, value) }")
        writer.line("end")

        if body_param
          ct = content_type_for(meth)
          if ct == "multipart/form-data"
            writer.line("request_info.add_header(\"Content-Type\", \"multipart/form-data\")")
            writer.line("io = IO::Memory.new")
            writer.line("form = HTTP::FormData::Builder.new(io)")
            writer.line("form.field(\"body\", #{body_param.name}.to_s)")
            writer.line("form.finish")
            writer.line("request_info.body = io.to_s.to_slice")
          else
            writer.line("request_info.add_header(\"Content-Type\", \"#{ct}\")")
            writer.line("request_info.body = #{body_param.name}.#{body_serializer_for(ct)}.to_slice")
          end
        end

        writer.line("unless request_info.contains_header?(\"Accept\")")
        writer.line("  request_info.add_header(\"Accept\", \"#{accept_for(meth)}\")")
        writer.line("end")
        writer.line("request_info.query_parameters = request_configuration.try(&.query_parameters_hash)")
        writer.line("request_info")
        writer.close_block
      end

      private def body_parameter_name(meth : CodeDOM::CodeMethod) : String?
        body = body_parameter(meth)
        body.try(&.name)
      end

      private def body_parameter(meth : CodeDOM::CodeMethod) : CodeDOM::CodeParameter?
        meth.parameters.find { |param| param.kind == CodeDOM::CodeParameterKind::RequestBody }
      end

      private def content_type_for(meth : CodeDOM::CodeMethod) : String
        ct = meth.content_type
        ct.empty? ? "application/json" : ct
      end

      private def body_serializer_for(content_type : String) : String
        case content_type
        when "text/plain"                        then "to_s"
        when "application/x-www-form-urlencoded" then "to_form_params.to_s"
        when "multipart/form-data"               then "to_multipart"
        when "application/xml", "text/xml"       then "to_xml.to_s"
        else                                          "to_json"
        end
      end

      private def accept_for(meth : CodeDOM::CodeMethod) : String
        return meth.accept_header_value if meth.should_add_accept_header?

        ct = meth.response_content_type
        ct.empty? ? "application/json" : ct
      end

      private def crystal_method_name(name : String) : String
        return name if name.empty?
        cleaned = name.gsub('-', "minus_").gsub('.', '_').gsub('+', "plus_")
        cleaned[0].downcase + cleaned[1..]
      end

      private def http_method_for(meth : CodeDOM::CodeMethod) : String
        case meth.http_method
        when CodeDOM::HttpMethod::Get     then "GET"
        when CodeDOM::HttpMethod::Post    then "POST"
        when CodeDOM::HttpMethod::Put     then "PUT"
        when CodeDOM::HttpMethod::Patch   then "PATCH"
        when CodeDOM::HttpMethod::Delete  then "DELETE"
        when CodeDOM::HttpMethod::Options then "OPTIONS"
        when CodeDOM::HttpMethod::Head    then "HEAD"
        else                                   "GET"
        end
      end

      private def path_for(meth : CodeDOM::CodeMethod) : String
        meth.path_segment.empty? ? meth.name : meth.path_segment
      end

      private def build_params(meth : CodeDOM::CodeMethod, current_ns_name : String = "") : String
        meth.parameters.map do |param|
          type_name = resolve_parameter_type(param.type.as?(CodeDOM::CodeType), current_ns_name)
          "#{param.name} : #{type_name}"
        end.join(", ")
      end

      private def resolve_parameter_type(type : CodeDOM::CodeType?, current_ns_name : String = "") : String
        return "Nil" unless type

        if type.collection?
          if !type.generic_type_parameter_values.empty?
            element_type = type.generic_type_parameter_values.first
            element_name = if !element_type.namespace_name.empty? && !current_ns_name.empty?
                             ns_name = relative_ns(element_type.namespace_name, current_ns_name)
                             "#{ns_name}::#{CrystalConventions.crystal_type(element_type.name)}"
                           else
                             CrystalConventions.crystal_type(element_type.name)
                           end
            "Array(#{element_name})"
          else
            "Array(JSON::Any)"
          end
        else
          if !type.namespace_name.empty? && !current_ns_name.empty?
            ns_name = relative_ns(type.namespace_name, current_ns_name)
            "#{ns_name}::#{CrystalConventions.crystal_type(type.name)}"
          else
            CrystalConventions.crystal_type(type.name)
          end
        end
      end

      private def build_return_type(meth : CodeDOM::CodeMethod, current_ns_name : String = "") : String
        # The stdlib adapter streams binary responses as IO instances. Model the
        # runtime contract rather than the OpenAPI `binary` schema marker.
        return "Channel(IO)" if meth.response_content_type == "application/octet-stream"

        if (rt = meth.return_type.as?(CodeDOM::CodeType)) && !rt.name.empty?
          resolved = resolve_method_type(rt, current_ns_name)
          # `send_no_content` reports the transport-level success sentinel. Keep
          # the CodeDOM's Nil type (which mirrors an OpenAPI operation with no
          # response schema), but expose the runtime type returned by the adapter.
          resolved == "Nil" ? "Channel(Success)" : "Channel(#{resolved})"
        else
          "Channel(Success)"
        end
      end

      private def collection_element_type(type : CodeDOM::CodeType?, current_ns_name : String) : String?
        return nil unless type && type.collection?

        if element_type = type.generic_type_parameter_values.first?
          resolve_method_type(element_type, current_ns_name)
        else
          "JSON::Any"
        end
      end

      private def resolve_method_type(type : CodeDOM::CodeType, current_ns_name : String = "") : String
        if type.collection?
          if !type.generic_type_parameter_values.empty?
            element_type = type.generic_type_parameter_values.first
            element_name = if !element_type.namespace_name.empty? && !current_ns_name.empty?
                             ns_name = relative_ns(element_type.namespace_name, current_ns_name)
                             "#{ns_name}::#{CrystalConventions.crystal_type(element_type.name)}"
                           else
                             CrystalConventions.crystal_type(element_type.name)
                           end
            "Array(#{element_name})"
          else
            "Array(JSON::Any)"
          end
        else
          if !type.namespace_name.empty? && !current_ns_name.empty?
            ns_name = relative_ns(type.namespace_name, current_ns_name)
            "#{ns_name}::#{CrystalConventions.crystal_type(type.name)}"
          else
            CrystalConventions.crystal_type(type.name)
          end
        end
      end

      private def build_error_mappings_arg(meth : CodeDOM::CodeMethod, current_ns_name : String = "") : String
        return "" if meth.error_mappings.empty?

        pairs = meth.error_mappings.compact_map do |code, type|
          next unless type = type.as?(CodeDOM::CodeType)
          type_name = if !type.namespace_name.empty? && !current_ns_name.empty?
                        ns_name = relative_ns(type.namespace_name, current_ns_name)
                        "#{ns_name}::#{type.name}"
                      else
                        type.name
                      end
          %("#{code}" => ->(body : String) { #{type_name}.from_json(body).as(OpenApi::Http::ApiError) })
        end

        return "" if pairs.empty?

        ", error_mappings: {#{pairs.join(", ")}}"
      end

      private def relative_ns(target_ns : String, current_ns : String) : String
        target_parts = target_ns.split('.', remove_empty: true)
        current_parts = current_ns.split('.', remove_empty: true)
        common = 0
        target_parts.each_with_index do |part, i|
          break unless i < current_parts.size && current_parts[i] == part
          common = i + 1
        end
        remaining = target_parts[common..]
        return target_ns if remaining.empty?
        remaining.map { |segment| pascal_case(segment) }.join("::")
      end

      private def pascal_case(str : String) : String
        str.split('_').map { |part| part.empty? ? part : part[0].upcase + part[1..] }.join
      end

      private def paging_next_link_property(method : CodeDOM::CodeMethod) : String?
        return_type = method.return_type.as?(CodeDOM::CodeType)
        return nil unless return_type
        return nil if return_type.name == "Nil" || return_type.name == "Success" || return_type.array?
        type_def = return_type.type_definition
        return nil unless type_def.is_a?(CodeDOM::CodeClass)
        find_next_link_property(type_def, method.paging_information.try(&.next_link_name))
      end

      private def paging_item_property(method : CodeDOM::CodeMethod) : String
        item_name = method.paging_information.try(&.item_name)
        return "value" if item_name.nil? || item_name.empty?

        return_type = method.return_type.as?(CodeDOM::CodeType)
        return item_name unless return_type
        type_def = return_type.type_definition
        return item_name unless type_def.is_a?(CodeDOM::CodeClass)

        find_property_by_wire_name(type_def, item_name) || item_name
      end

      private def find_next_link_property(klass : CodeDOM::CodeClass, configured_name : String? = nil) : String?
        klass.properties.each do |prop|
          return prop.name if configured_name && !configured_name.empty? && prop.wire_name == configured_name
          return prop.name if configured_name.nil? || configured_name.empty? ? prop.name == "odata_next_link" : false
        end
        if !klass.parent_class_name.empty? && (ns = klass.parent).is_a?(CodeDOM::CodeNamespace)
          if parent_klass = ns.find_child_by_name(klass.parent_class_name, find_in_child_elements: false)
            if parent_klass.is_a?(CodeDOM::CodeClass)
              return find_next_link_property(parent_klass, configured_name)
            end
          end
        end
        nil
      end

      private def find_property_by_wire_name(klass : CodeDOM::CodeClass, wire_name : String) : String?
        klass.properties.each do |prop|
          return prop.name if prop.wire_name == wire_name
        end
        if !klass.parent_class_name.empty? && (ns = klass.parent).is_a?(CodeDOM::CodeNamespace)
          if parent_klass = ns.find_child_by_name(klass.parent_class_name, find_in_child_elements: false)
            if parent_klass.is_a?(CodeDOM::CodeClass)
              return find_property_by_wire_name(parent_klass, wire_name)
            end
          end
        end
        nil
      end
    end
  end
end
