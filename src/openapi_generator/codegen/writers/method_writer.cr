module OpenApiGenerator
  module Codegen
    class MethodWriter
      def write(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        if meth.documentation.description_available?
          writer.line("# #{meth.documentation.description_template}")
        end

        case meth.kind
        when CodeDOM::CodeMethodKind::QueryParametersMapper
          write_query_parameters_mapper(writer, meth)
        when CodeDOM::CodeMethodKind::RawUrlBuilder
          write_raw_url_builder(writer, meth)
        else
          write_executor_method(writer, meth)
          writer.blank_line
          write_request_info_method(writer, meth)
        end
      end

      private def write_raw_url_builder(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        parent_class = meth.parent
        return unless parent_class.is_a?(CodeDOM::CodeClass)

        param_name = meth.parameters.first?.try(&.name) || "raw_url"
        method_name = crystal_method_name(meth.name)

        writer.start_block("def #{method_name}(#{param_name} : String)")
        writer.line("raise ArgumentError.new(\"#{param_name} cannot be nil\") if #{param_name}.nil?")
        writer.line("#{parent_class.name}.new(#{param_name}, @request_adapter)")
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

      private def write_executor_method(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        params = build_params(meth)
        return_type = build_return_type(meth)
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

        if rt = meth.return_type
          type_name = resolve_method_type(rt)
        else
          type_name = "Nil"
        end

        if meth.response_content_type == "application/octet-stream"
          error_args = build_error_mappings_arg(meth)
          writer.line("@request_adapter.send_stream(request_info#{error_args})")
        elsif (paging_prop = paging_next_link_property(meth.return_type))
          error_args = build_error_mappings_arg(meth)
          writer.line("channel = @request_adapter.send(request_info, #{type_name}#{error_args})")
          writer.line("response = channel.receive?")
          writer.start_block("while response && response.#{paging_prop}")
          writer.line("next_ri = RequestInfo.new(http_method: \"GET\", url_template: response.#{paging_prop}.not_nil!, path_parameters: @path_parameters)")
          writer.line("next_ri.add_header(\"Accept\", \"application/json\")")
          writer.line("next_channel = @request_adapter.send(next_ri, #{type_name}#{error_args})")
          writer.line("next_page = next_channel.receive?")
          writer.line("break unless next_page")
          writer.line("response.value.concat(next_page.value) if response.responds_to?(:value) && next_page.responds_to?(:value)")
          writer.line("response.#{paging_prop} = next_page.#{paging_prop}")
          writer.close_block
        elsif type_name == "Nil"
          error_args = build_error_mappings_arg(meth)
          writer.line("@request_adapter.send_no_content(request_info#{error_args})")
        else
          error_args = build_error_mappings_arg(meth)
          writer.line("@request_adapter.send(request_info, #{type_name}#{error_args})")
        end
        writer.close_block
      end

      private def write_request_info_method(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        method_name = crystal_method_name(meth.name)
        body_param = body_parameter(meth)

        sig_params = if body_param
                       type_name = resolve_parameter_type(body_param.type.as?(CodeDOM::CodeType))
                       "#{body_param.name} : #{type_name}, request_configuration : RequestConfiguration?"
                     else
                       "request_configuration : RequestConfiguration?"
                     end
        signature = "private def to_#{method_name}_request_information(#{sig_params}) : RequestInfo"

        writer.start_block(signature)
        writer.line("request_info = RequestInfo.new(")
        writer.line("  http_method: \"#{http_method_for(meth)}\",")
        writer.line("  url_template: @url_template,")
        writer.line("  path_parameters: @path_parameters")
        writer.line(")")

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

        writer.line("request_info.add_header(\"Accept\", \"#{accept_for(meth)}\")")
        writer.line("request_info.query_parameters = request_configuration.try(&.query_parameters)")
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

      private def build_params(meth : CodeDOM::CodeMethod) : String
        meth.parameters.map do |param|
          type_name = resolve_parameter_type(param.type.as?(CodeDOM::CodeType))
          "#{param.name} : #{type_name}"
        end.join(", ")
      end

      private def resolve_parameter_type(type : CodeDOM::CodeType?) : String
        return "Nil" unless type

        if type.array?
          if !type.generic_type_parameter_values.empty?
            element_type = type.generic_type_parameter_values.first
            element_name = CrystalConventions.crystal_type(element_type.name)
            "Array(#{element_name})"
          else
            "Array(JSON::Any)"
          end
        else
          CrystalConventions.crystal_type(type.name)
        end
      end

      private def build_return_type(meth : CodeDOM::CodeMethod) : String
        if (rt = meth.return_type) && !rt.name.empty?
          resolved = resolve_method_type(rt)
          "Channel(#{resolved})"
        else
          "Channel(Nil)"
        end
      end

      private def resolve_method_type(type : CodeDOM::CodeType) : String
        if type.array?
          if !type.generic_type_parameter_values.empty?
            element_type = type.generic_type_parameter_values.first
            element_name = CrystalConventions.crystal_type(element_type.name)
            "Array(#{element_name})"
          else
            "Array(JSON::Any)"
          end
        else
          CrystalConventions.crystal_type(type.name)
        end
      end

      private def build_error_mappings_arg(meth : CodeDOM::CodeMethod) : String
        return "" if meth.error_mappings.empty?

        pairs = meth.error_mappings.compact_map do |code, type|
          next unless type
          %("#{code}" => #{type.name})
        end

        return "" if pairs.empty?

        ", error_mappings: {#{pairs.join(", ")}}"
      end

      private def paging_next_link_property(return_type : CodeDOM::CodeType?) : String?
        return nil unless return_type
        return nil if return_type.name == "Nil" || return_type.array?
        type_def = return_type.type_definition
        return nil unless type_def.is_a?(CodeDOM::CodeClass)
        type_def.properties.each do |prop|
          return prop.name if prop.name == "odata_next_link"
        end
        nil
      end
    end
  end
end
