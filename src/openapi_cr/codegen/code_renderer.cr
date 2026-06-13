module OpenapiCr
  module Codegen
    class CodeRenderer
      @class_writer : ClassWriter

      def initialize(@root_path : String)
        @class_writer = ClassWriter.new
      end

      def render_to_file(
        element : CodeDOM::CodeElement,
        ns : CodeDOM::CodeNamespace,
      ) : String
        path = compute_path(ns, element)
        Dir.mkdir_p(File.dirname(path))

        File.open(path, "w") do |file|
          writer = LanguageWriter.new(file)
          write_preamble(writer, ns)
          write_element(element, writer)
        end

        path
      end

      private def write_preamble(writer : LanguageWriter, ns : CodeDOM::CodeNamespace) : Nil
        depth = ns.name.split('.').count { |seg| !seg.empty? } + 2
        prefix = "../" * depth
        writer.line("require \"#{prefix}http/abstractions\"")
        writer.line("require \"#{prefix}http/auth_provider\"")
        writer.blank_line
        writer.line("include OpenapiCr::Http")
        writer.blank_line
      end

      def render_namespace(ns : CodeDOM::CodeNamespace) : Array(String)
        paths = [] of String
        children = ns.get_child_elements(inner_only: true)
        children.each do |child|
          if child.is_a?(CodeDOM::CodeClass) || child.is_a?(CodeDOM::CodeEnum)
            paths << render_to_file(child, ns)
          elsif child.is_a?(CodeDOM::CodeNamespace)
            paths.concat(render_namespace(child))
          end
        end
        paths
      end

      def write_element(element : CodeDOM::CodeElement, writer : LanguageWriter) : Nil
        case element
        when CodeDOM::CodeClass
          @class_writer.write(writer, element)
        when CodeDOM::CodeEnum
          write_enum(element, writer)
        when CodeDOM::CodeProperty
          ClassWriter.new.property_writer.write(writer, element)
        when CodeDOM::CodeMethod
          ClassWriter.new.method_writer.write(writer, element)
        else
          writer.line("# (unhandled code element: #{element.class})")
        end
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

        file_name = "#{to_snake_case(element.name)}.cr"
        File.join(@root_path, ns_segments.join("/"), file_name)
      end

      private def to_snake_case(name : String) : String
        result = String.build do |str|
          name.each_char_with_index do |char, idx|
            if char.ascii_uppercase? && idx > 0
              str << '_'
            end
            str << char.downcase
          end
        end
        result
      end
    end
  end
end
