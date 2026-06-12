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

        write_includes(writer, klass)
        write_properties(writer, klass)
        write_indexer(writer, klass) if klass.kind == CodeDOM::CodeClassKind::RequestBuilder
        @constructor_writer.write(writer, klass)
        write_methods(writer, klass)
        writer.close_block
      end

      private def resolve_superclass(klass : CodeDOM::CodeClass) : String
        ""
      end

      private def write_includes(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        case klass.kind
        when CodeDOM::CodeClassKind::Model
          writer.line("include JSON::Serializable")
        end
      end

      private def write_properties(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        klass.properties.each do |prop|
          @property_writer.write(writer, prop)
        end
        klass.unordered_properties.each do |prop|
          next if prop.kind == CodeDOM::CodePropertyKind::RequestBuilder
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
