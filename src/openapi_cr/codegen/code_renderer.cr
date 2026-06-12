module OpenapiCr
  module Codegen
    class CodeRenderer
      @property_writer : PropertyWriter
      @method_writer : MethodWriter
      @constructor_writer : ConstructorWriter

      def initialize(@root_path : String)
        @property_writer = PropertyWriter.new
        @method_writer = MethodWriter.new
        @constructor_writer = ConstructorWriter.new
      end

      def render_to_file(
        element : CodeDOM::CodeElement,
        ns : CodeDOM::CodeNamespace,
      ) : String
        path = compute_path(ns, element)
        Dir.mkdir_p(File.dirname(path))

        File.open(path, "w") do |file|
          writer = LanguageWriter.new(file)
          write_element(element, writer)
        end

        path
      end

      def write_element(element : CodeDOM::CodeElement, writer : LanguageWriter) : Nil
        case element
        when CodeDOM::CodeClass
          write_class(element, writer)
        when CodeDOM::CodeEnum
          write_enum(element, writer)
        when CodeDOM::CodeProperty
          @property_writer.write(writer, element)
        when CodeDOM::CodeMethod
          @method_writer.write(writer, element)
        else
          writer.line("# (unhandled code element: #{element.class})")
        end
      end

      private def write_class(klass : CodeDOM::CodeClass, writer : LanguageWriter) : Nil
        writer.start_block("class #{klass.name}")
        @constructor_writer.write(writer, klass)
        writer.close_block
      end

      private def write_enum(enum_def : CodeDOM::CodeEnum, writer : LanguageWriter) : Nil
        writer.line("enum #{enum_def.name}")
        enum_def.options.each do |opt|
          writer.line("  #{opt.name}")
        end
        writer.line("end")
      end

      private def compute_path(ns : CodeDOM::CodeNamespace, element : CodeDOM::CodeElement) : String
        ns_segments = ns.name
          .split('.')
          .reject(&.empty?)

        file_name = "#{element.name.downcase}.cr"
        File.join(@root_path, ns_segments.join("/"), file_name)
      end
    end
  end
end
