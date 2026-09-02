module OpenApiGenerator
  module Codegen
    class ClassWriter
      getter property_writer : PropertyWriter
      getter method_writer : MethodWriter
      @constructor_writer : ConstructorWriter

      def initialize
        @property_writer = PropertyWriter.new
        @method_writer = MethodWriter.new
        @constructor_writer = ConstructorWriter.new
      end

      def write(writer : LanguageWriter, klass : CodeDOM::CodeClass, *, current_ns_name : String = "") : Nil
        if klass.documentation.description_available?
          klass.documentation.description_template.each_line { |line| writer.line("# #{line.strip}") }
        end

        superclass = resolve_superclass(klass)
        declaration = if superclass.empty?
                        "class #{klass.name}"
                      else
                        "class #{klass.name} < #{superclass}"
                      end
        writer.start_block(declaration)
        write_body(writer, klass, current_ns_name)
        writer.close_block("end # class #{klass.name}")
      end

      private def write_body(writer : LanguageWriter, klass : CodeDOM::CodeClass, current_ns_name : String = "") : Nil
        case klass.kind
        when CodeDOM::CodeClassKind::Model, CodeDOM::CodeClassKind::ErrorModel
          write_model_body(writer, klass, current_ns_name)
        when CodeDOM::CodeClassKind::RequestBuilder
          write_request_builder_body(writer, klass, current_ns_name)
        when CodeDOM::CodeClassKind::QueryParameters
          writer.line("include Serde::Auto")
          writer.line("include OpenApi::Http::RequestQueryParameters")
          writer.blank_line
          write_properties(writer, klass, current_ns_name: current_ns_name)
          writer.blank_line
          writer.start_block("def initialize")
          writer.close_block
          writer.blank_line
          write_query_parameters_to_hash(writer, klass)
        else
          write_includes(writer, klass)
          write_properties(writer, klass)
          @constructor_writer.write(writer, klass)
          write_methods(writer, klass)
        end
      end

      private def write_model_body(writer : LanguageWriter, klass : CodeDOM::CodeClass, current_ns_name : String = "") : Nil
        has_backing_store = klass.get_property_of_kind(CodeDOM::CodePropertyKind::BackingStore)

        if has_backing_store
          writer.line("include BackedModel")
          writer.blank_line
          write_properties(writer, klass, for_model: true, current_ns_name: current_ns_name)
          writer.blank_line
          write_from_json(writer, klass)
          writer.blank_line
          write_to_json(writer, klass)
        else
          writer.line("include Serde::Auto")
          write_discriminator(writer, klass)
          writer.blank_line
          write_properties(writer, klass, for_model: true, current_ns_name: current_ns_name)
          writer.blank_line
          write_keyword_initialize(writer, klass)
        end
      end

      private def write_request_builder_body(writer : LanguageWriter, klass : CodeDOM::CodeClass, current_ns_name : String = "") : Nil
        is_root = klass.parent_class_name.empty?
        if is_root
          writer.line("include OpenApi::RequestAliases")
          writer.blank_line
        end
        write_includes(writer, klass)
        write_properties(writer, klass, is_root: is_root, current_ns_name: current_ns_name)
        write_indexer(writer, klass, current_ns_name)
        @constructor_writer.write(writer, klass, is_root_client: is_root)
        write_methods(writer, klass, current_ns_name)
      end

      private def resolve_superclass(klass : CodeDOM::CodeClass) : String
        klass.parent_class_name
      end

      private def write_discriminator(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        disc = klass.discriminator_property_name
        return if disc.nil? || disc.empty?

        mapping_parts = klass.discriminator_mapping.map { |k, v| "\"#{k}\" => #{v}" }
        if mapping_parts.empty?
          writer.line("# discriminator #{disc} (no subtypes registered)")
        else
          writer.line("use_discriminator \"#{disc}\", {#{mapping_parts.join(", ")}}")
        end
      end

      private def write_includes(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        case klass.kind
        when CodeDOM::CodeClassKind::Model
          # Parsable + AdditionalDataHolder written in write_model_body
        end
      end

      private def write_properties(writer : LanguageWriter, klass : CodeDOM::CodeClass, for_model : Bool = false, is_root : Bool = false, current_ns_name : String = "") : Nil
        klass.properties.each do |prop|
          @property_writer.write(writer, prop, for_model: for_model, is_root: is_root, current_ns_name: current_ns_name)
        end
      end

      private def write_indexer(writer : LanguageWriter, klass : CodeDOM::CodeClass, current_ns_name : String = "") : Nil
        indexers = klass.get_child_elements(inner_only: true).select(CodeDOM::CodeIndexer)
        return if indexers.empty?
        indexers.each do |indexer|
          param = indexer.index_parameter
          return_type = indexer.return_type
          if param && return_type
            type_name = if (rt = return_type.as?(CodeDOM::CodeType)) && !rt.namespace_name.empty? && !current_ns_name.empty?
                          ns_name = relative_ns_name(rt.namespace_name, current_ns_name)
                          "#{ns_name}::#{CrystalConventions.crystal_type(rt.name)}"
                        else
                          CrystalConventions.crystal_type(return_type.name)
                        end
            param_type_name = param.type.try(&.name)
            param_type = param_type_name ? CrystalConventions.crystal_type(param_type_name) : "String"
            writer.start_block("def [](#{param.name} : #{param_type}) : #{type_name}")
            writer.line("#{type_name}.new(")
            writer.line("  @path_parameters.merge({\"#{param.serialization_name.empty? ? param.name : param.serialization_name}\" => #{param.name}}),")
            writer.line("  @request_adapter")
            writer.line(")")
            writer.close_block
          end
        end
      end

      private def write_methods(writer : LanguageWriter, klass : CodeDOM::CodeClass, current_ns_name : String = "") : Nil
        klass.methods.each do |meth|
          @method_writer.write(writer, meth, current_ns_name: current_ns_name)
        end
      end

      private def write_from_json(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        writer.start_block("def self.from_json(string : String) : self")
        writer.line("data = JSON.parse(string)")
        writer.line("instance = new")
        writer.line("instance.backing_store.initialization_completed = false")
        writer.blank_line

        klass.properties.each do |prop|
          next if prop.kind == CodeDOM::CodePropertyKind::BackingStore
          next if prop.kind == CodeDOM::CodePropertyKind::AdditionalData

          prop_name = prop.name
          wire_name = prop.wire_name
          type_name = property_writer.resolve_type_name(prop.type.as?(CodeDOM::CodeType), true)

          extractor = property_writer.backing_store_json_extractor(wire_name, type_name)
          setter = property_writer.backing_store_setter_expr(prop_name, type_name)

          writer.line("if #{extractor}")
          writer.line("  #{setter}")
          writer.line("end")
          writer.blank_line
        end

        writer.line("instance.backing_store.initialization_completed = true")
        writer.line("instance")
        writer.close_block
      end

      private def write_to_json(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        writer.start_block("def to_json(json : JSON::Builder) : Nil")
        writer.line("json.start_document")
        writer.line("json.start_object")

        klass.properties.each do |prop|
          next if prop.kind == CodeDOM::CodePropertyKind::BackingStore
          next if prop.kind == CodeDOM::CodePropertyKind::AdditionalData

          prop_name = prop.name
          wire_name = prop.wire_name

          writer.start_block("if v = #{prop_name}")
          writer.line("unless @backing_store.return_only_changed_values? || @backing_store.changed_values.has_key?(\"#{wire_name}\")")
          writer.line("  next")
          writer.line("end")
          writer.line("json.field(\"#{wire_name}\", v)")
          writer.close_block
        end

        writer.line("json.end_object")
        writer.line("json.end_document")
        writer.close_block
        writer.blank_line

        writer.start_block("def to_json : String")
        writer.line("io = IO::Memory.new")
        writer.line("builder = JSON::Builder.new(io)")
        writer.line("to_json(builder)")
        writer.line("io.to_s")
        writer.close_block
      end

      private def write_query_parameters_to_hash(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        qp_props = klass.properties.select { |property| property.kind == CodeDOM::CodePropertyKind::QueryParameter }
        return if qp_props.empty?

        writer.start_block("def to_query_parameters : Hash(String, String)")
        writer.line("h = {} of String => String")
        qp_props.each do |prop|
          api_name = prop.serialization_name.empty? ? prop.name : prop.serialization_name
          writer.line("if v = @#{prop.name}")
          if prop.type.try(&.collection?)
            writer.line("  h[\"#{api_name}\"] = v.join(\",\")")
          else
            writer.line("  h[\"#{api_name}\"] = v.to_s")
          end
          writer.line("end")
        end
        writer.line("h")
        writer.close_block
      end

      private def write_keyword_initialize(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        props = klass.properties.reject { |property| property.kind == CodeDOM::CodePropertyKind::BackingStore }
        return if props.empty?

        writer.start_block("def initialize(")
        writer.line("*,")
        props.each do |prop|
          type_str = crystal_type_for_property(prop)
          type_name = prop.type.try(&.name)
          default = if prop.type.try(&.nullable?) == false
                      nil
                    elsif type_name == "String"
                      "\"\""
                    elsif prop.type.try(&.collection?)
                      elem = prop.type.as(CodeDOM::CodeType).generic_type_parameter_values.first?
                      elem_name = elem ? crystal_type_name(elem.name) : "JSON::Any"
                      "[] of #{elem_name}"
                    else
                      "nil"
                    end
          ivar_name = prop.name
            .gsub('+', "plus_")
            .gsub('-', "minus_")
            .gsub('.', '_')
          ivar_name = ivar_name[0].downcase + ivar_name[1..] unless ivar_name.empty?
          initializer = default ? " = #{default}" : ""
          writer.line("@#{ivar_name} : #{type_str}#{initializer},")
        end
        writer.line(")")
        writer.close_block
      end

      private def crystal_type_for_property(prop : CodeDOM::CodeProperty) : String
        return "Nil" unless t = prop.type.as?(CodeDOM::CodeType)
        base = case t.name.downcase
               when "string"                                 then "String"
               when "integer", "int32"                       then "Int32"
               when "int64"                                  then "Int64"
               when "number", "float64", "double", "decimal" then "Float64"
               when "boolean", "bool"                        then "Bool"
               when "array"
                 elem = t.generic_type_parameter_values.first?
                 elem_name = elem ? crystal_type_name(elem.name) : "JSON::Any"
                 "Array(#{elem_name})"
               when "nil", "void" then "Nil"
               else
                 if td = t.type_definition
                   CrystalConventions.crystal_type(td.name)
                 else
                   CrystalConventions.crystal_type(t.name)
                 end
               end
        t.nullable? ? "#{base} | Nil" : base
      end

      private def crystal_type_name(name : String) : String
        CrystalConventions.crystal_type(name)
      end

      def relative_ns_name(target_ns : String, current_ns : String) : String
        return target_ns if current_ns.empty? || target_ns.empty?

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
    end
  end
end
