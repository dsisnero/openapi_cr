module OpenApiGenerator
  module Codegen
    class PropertyWriter
      # ameba:disable Metrics/CyclomaticComplexity
      def write(writer : LanguageWriter, prop : CodeDOM::CodeProperty, for_model : Bool = false, is_root : Bool = false, current_ns_name : String = "") : Nil
        prop_name = crystal_property_name(prop.name)

        if prop.documentation.description_available?
          prop.documentation.description_template.each_line { |line| writer.line("# #{line.strip}") }
        end

        if prop.kind == CodeDOM::CodePropertyKind::QueryParameter
          api_name = prop.serialization_name.empty? ? prop.name : prop.serialization_name
          writer.line("@[Serde::Field(key: \"#{api_name}\")]")
          writer.line("# query: #{api_name}")
        elsif for_model && prop.write_only?
          api_name = prop.serialization_name.empty? ? prop.name : prop.serialization_name
          writer.line("@[Serde::Field(key: \"#{api_name}\", skip_deserialize: true)]")
        elsif for_model && (sn = prop.serialization_name) && !sn.empty? && sn != prop.name
          writer.line("@[Serde::Field(key: \"#{sn}\")]")
        end

        case prop.kind
        when CodeDOM::CodePropertyKind::UrlTemplate
          write_url_template(writer, prop, prop_name)
        when CodeDOM::CodePropertyKind::PathParameters
          writer.line("getter #{prop_name} : Hash(String, String) = {} of String => String")
        when CodeDOM::CodePropertyKind::RequestAdapter
          writer.line("getter #{prop_name} : RequestAdapter")
        when CodeDOM::CodePropertyKind::RequestBuilder
          write_request_builder_prop(writer, prop, prop_name, for_model, is_root, current_ns_name)
        when CodeDOM::CodePropertyKind::BackingStore
          writer.line("@backing_store : BackingStore = BackingStoreFactory.instance.call")
        else
          write_model_prop(writer, prop, prop_name, for_model, current_ns_name)
        end
      end

      private def write_url_template(writer : LanguageWriter, prop : CodeDOM::CodeProperty, prop_name : String)
        default_val = prop.default_value.empty? ? "\"\"" : "\"#{prop.default_value}\""
        writer.line("getter #{prop_name} : String = #{default_val}")
      end

      private def write_request_builder_prop(writer : LanguageWriter, prop : CodeDOM::CodeProperty, prop_name : String, for_model : Bool, is_root : Bool, current_ns_name : String = "")
        type_name = resolve_type_name(prop.type.as?(CodeDOM::CodeType), for_model)
        # Use namespace-qualified name when the property type has a target namespace
        if (pt = prop.type.as?(CodeDOM::CodeType)) && !pt.namespace_name.empty? && !current_ns_name.empty?
          type_name = qualified_type_name(pt, current_ns_name)
        end
        writer.start_block("def #{prop_name} : #{type_name}")
        writer.line("#{type_name}.new(@path_parameters, @request_adapter)")
        writer.close_block("end")
      end

      private def write_model_prop(writer : LanguageWriter, prop : CodeDOM::CodeProperty, prop_name : String, for_model : Bool, current_ns_name : String) : Nil
        if parent_has_backing_store?(prop)
          write_backed_model_prop(writer, prop, prop_name)
        else
          type_name = resolve_type_name(prop.type.as?(CodeDOM::CodeType), for_model)
          if type = prop.type.as?(CodeDOM::CodeType)
            # Query arrays can wrap a generated enum. Render from the generic
            # element explicitly so the public property and its comma-joined
            # wire serialization agree.
            if prop.kind == CodeDOM::CodePropertyKind::QueryParameter && type.collection?
              element_type = type.generic_type_parameter_values.first? || type
              type_name = "Array(#{CrystalConventions.crystal_type(element_type.name)})"
            elsif !type.namespace_name.empty? && !current_ns_name.empty?
              type_name = qualified_type_name(type, current_ns_name)
            end
          end
          suffix = if prop.kind == CodeDOM::CodePropertyKind::QueryParameter
                     "?"
                   elsif for_model && prop.type.try(&.nullable?)
                     "?"
                   else
                     ""
                   end
          writer.line("property #{prop_name} : #{type_name}#{suffix}")
        end
      end

      private def write_backed_model_prop(writer : LanguageWriter, prop : CodeDOM::CodeProperty, prop_name : String)
        type_name = resolve_type_name(prop.type.as?(CodeDOM::CodeType), true)
        wire_name = prop.wire_name

        case prop.kind
        when CodeDOM::CodePropertyKind::Custom, CodeDOM::CodePropertyKind::AdditionalData
          # Getter: backing_store.get("wireName").try(&.as_TYPE?)
          getter_expr = backing_store_getter(wire_name, type_name)
          writer.start_block("def #{prop_name} : #{type_name}?")
          writer.line(getter_expr)
          writer.close_block

          # Setter: backing_store.set("wireName", value)
          writer.start_block("def #{prop_name}=(value : #{type_name}?)")
          writer.line("@backing_store.set(\"#{wire_name}\", value)")
          writer.close_block
        end
      end

      private def backing_store_getter(wire_name : String, type_name : String) : String
        case type_name.downcase
        when "string"
          "@backing_store.get(\"#{wire_name}\").try(&.as_s?)"
        when "int32", "integer"
          "@backing_store.get(\"#{wire_name}\").try(&.as_i64?).try(&.to_i32)"
        when "int64"
          "@backing_store.get(\"#{wire_name}\").try(&.as_i64?)"
        when "float64", "number"
          "@backing_store.get(\"#{wire_name}\").try(&.as_f64?)"
        when "bool", "boolean"
          "@backing_store.get(\"#{wire_name}\").try(&.as_bool?)"
        when "bytes"
          "@backing_store.get(\"#{wire_name}\").try(&.as_s?).try(&.to_slice)"
        when "time", "datetimeoffset"
          "@backing_store.get(\"#{wire_name}\").try(&.as_s?).try { |v| Time.parse_rfc3339(v) }"
        else
          "@backing_store.get(\"#{wire_name}\")"
        end
      end

      private def parent_has_backing_store?(prop : CodeDOM::CodeProperty) : CodeDOM::CodeProperty?
        parent = prop.parent
        return nil unless parent.is_a?(CodeDOM::CodeClass)
        parent.get_property_of_kind(CodeDOM::CodePropertyKind::BackingStore)
      end

      private def crystal_property_name(name : String) : String
        return name if name.empty?
        cleaned = name
          .gsub('$', "")
          .gsub('+', "plus_")
          .gsub('-', "minus_")
          .gsub('.', '_')
        cleaned = cleaned[0].downcase + cleaned[1..]
        cleaned
      end

      def resolve_type_name(type : CodeDOM::CodeType?, for_model : Bool) : String
        return "Nil" unless type

        name = if td = type.type_definition
                 td.name
               else
                 type.name
               end
        base = CrystalConventions.crystal_type(name)

        if type.collection?
          if !type.generic_type_parameter_values.empty?
            element_type = type.generic_type_parameter_values.first
            element_name = CrystalConventions.crystal_type(element_type.name)
            return "Array(#{element_name})"
          elsif definition = type.type_definition
            return "Array(#{CrystalConventions.crystal_type(definition.name)})"
          else
            return "Array(JSON::Any)"
          end
        end

        base
      end

      def backing_store_json_extractor(wire_name : String, type_name : String) : String
        raw_name = wire_name.gsub("\"", "\\\"")
        inner = case type_name.downcase
                when "string"            then ".as_s?"
                when "int32", "integer"  then ".as_i64?"
                when "int64"             then ".as_i64?"
                when "float64", "number" then ".as_f64?"
                when "bool", "boolean"   then ".as_bool?"
                when "bytes"             then ".as_s?"
                else                          ""
                end
        "v = data[\"#{raw_name}\"]?.try(&#{inner})"
      end

      def backing_store_setter_expr(prop_name : String, type_name : String) : String
        coercion = case type_name.downcase
                   when "int32" then ".to_i32"
                   when "int64" then ".to_i64"
                   else              ""
                   end
        "instance.#{prop_name} = v#{coercion}"
      end

      private def pascal_case(str : String) : String
        str.split('_').map { |part| part.empty? ? part : part[0].upcase + part[1..] }.join
      end

      def qualified_type_name(type : CodeDOM::CodeType, current_ns : String) : String
        return CrystalConventions.crystal_type(type.name) if type.namespace_name.empty? || current_ns.empty?

        target_parts = type.namespace_name.split('.', remove_empty: true)
        current_parts = current_ns.split('.', remove_empty: true)

        common = 0
        target_parts.each_with_index do |part, i|
          break unless i < current_parts.size && current_parts[i] == part
          common = i + 1
        end

        remaining = target_parts[common..]
        return CrystalConventions.crystal_type(type.name) if remaining.empty?

        ns_prefix = remaining.map { |segment| pascal_case(segment) }.join("::")
        "#{ns_prefix}::#{CrystalConventions.crystal_type(type.name)}"
      end
    end
  end
end
