module OpenapiCr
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

      def write(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        superclass = resolve_superclass(klass)
        declaration = if superclass.empty?
                        "class #{klass.name}"
                      else
                        "class #{klass.name} < #{superclass}"
                      end
        writer.start_block(declaration)
        write_body(writer, klass)
        writer.close_block
      end

      private def write_body(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        case klass.kind
        when CodeDOM::CodeClassKind::Model
          write_model_body(writer, klass)
        when CodeDOM::CodeClassKind::RequestBuilder
          write_request_builder_body(writer, klass)
        else
          write_includes(writer, klass)
          write_properties(writer, klass)
          @constructor_writer.write(writer, klass)
          write_methods(writer, klass)
        end
      end

      private def write_model_body(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        writer.line("include Parsable")
        writer.line("include AdditionalDataHolder")
        writer.blank_line

        write_properties(writer, klass)
        writer.blank_line

        writer.line("@additional_data : Hash(String, JSON::Any) = {} of String => JSON::Any")
        writer.blank_line

        write_accessors(writer, klass, "additional_data")
        writer.blank_line

        write_field_deserializers(writer, klass)
        writer.blank_line

        write_serialize(writer, klass)
      end

      private def write_request_builder_body(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        write_includes(writer, klass)
        write_properties(writer, klass)
        write_indexer(writer, klass)
        @constructor_writer.write(writer, klass)
        write_methods(writer, klass)
      end

      private def write_field_deserializers(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        writer.start_block("def get_field_deserializers : Hash(String, Proc(ParseNode, Nil))")
        klass.properties.each do |prop|
          writer.line("\"#{prop.name}\" => ->(n : ParseNode) { @#{prop.name} = n.get_string_value },")
        end
        writer.close_block
      end

      private def write_serialize(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        writer.start_block("def serialize(writer : SerializationWriter)")
        klass.properties.each do |prop|
          writer.line("writer.write_string_value(\"#{prop.name}\", @#{prop.name})")
        end
        writer.line("writer.write_any_value(\"additionalData\", @additional_data)")
        writer.close_block
      end

      private def write_accessors(writer : LanguageWriter, klass : CodeDOM::CodeClass, name : String) : Nil
        writer.start_block("def #{name} : Hash(String, JSON::Any)")
        writer.line("@#{name}")
        writer.close_block
        writer.start_block("def #{name}=(value : Hash(String, JSON::Any))")
        writer.line("@#{name} = value")
        writer.close_block
      end

      private def resolve_superclass(klass : CodeDOM::CodeClass) : String
        ""
      end

      private def write_includes(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        case klass.kind
        when CodeDOM::CodeClassKind::Model
          # Parsable + AdditionalDataHolder written in write_model_body
        end
      end

      private def write_properties(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        klass.properties.each do |prop|
          @property_writer.write(writer, prop)
        end
      end

      private def write_indexer(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        indexers = klass.get_child_elements(inner_only: true).select(CodeDOM::CodeIndexer)
        return if indexers.empty?
        indexers.each do |indexer|
          param = indexer.index_parameter
          return_type = indexer.return_type
          if param && return_type
            type_name = CrystalConventions.crystal_type(return_type.name)
            writer.start_block("def [](#{param.name} : String) : #{type_name}")
            writer.line("#{type_name}.new(")
            writer.line("  @path_parameters.merge({\"#{param.name}\" => #{param.name}}),")
            writer.line("  @request_adapter")
            writer.line(")")
            writer.close_block
          end
        end
      end

      private def write_methods(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        klass.methods.each do |meth|
          @method_writer.write(writer, meth)
        end
      end
    end
  end
end
