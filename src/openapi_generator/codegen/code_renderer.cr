module OpenApiGenerator
  module Codegen
    class CodeRenderer
      @class_writer : ClassWriter
      @class_path_map : Hash(String, String)

      def initialize(@root_path : String)
        @class_writer = ClassWriter.new
        @class_path_map = {} of String => String
      end

      def render_namespace(ns : CodeDOM::CodeNamespace) : Array(String)
        @class_path_map.clear
        paths = render_all(ns)
        resolve_requires(paths, ns)
        paths
      end

      private def render_all(ns : CodeDOM::CodeNamespace) : Array(String)
        paths = [] of String
        children = ns.get_child_elements(inner_only: true)
        children.each do |child|
          if child.is_a?(CodeDOM::CodeClass)
            file_path = render_to_file(child, ns)
            @class_path_map[child.name] = file_path
            paths << file_path
            # Also render nested classes (e.g. query parameter classes)
            child.get_child_elements(inner_only: true).each do |nested|
              if nested.is_a?(CodeDOM::CodeClass)
                nested_path = render_to_file(nested, ns)
                @class_path_map[nested.name] = nested_path
                paths << nested_path
              end
            end
          elsif child.is_a?(CodeDOM::CodeEnum)
            file_path = render_to_file(child, ns)
            @class_path_map[child.name] = file_path
            paths << file_path
          elsif child.is_a?(CodeDOM::CodeNamespace)
            paths.concat(render_all(child))
          end
        end
        paths
      end

      private def resolve_requires(paths : Array(String), ns : CodeDOM::CodeNamespace) : Nil
        return if @class_path_map.empty?

        paths.each do |file_path|
          insert_requires(file_path, ns)
        end
      end

      private def insert_requires(file_path : String, ns : CodeDOM::CodeNamespace) : Nil
        class_name = File.basename(file_path, ".cr").split('_').map(&.capitalize).join
        return unless klass = find_class(class_name, ns)

        references = referenced_types(klass)
        return if references.empty?

        require_lines = references.compact_map do |ref_name|
          next unless target_path = @class_path_map[ref_name]?
          relative = relative_require(file_path, target_path)
          "require \"#{relative}\""
        end

        return if require_lines.empty?

        content = File.read(file_path)
        lines = content.lines

        insert_at = find_insertion_point(lines)
        new_lines = lines[0...insert_at] + require_lines + [""] + lines[insert_at..]

        File.write(file_path, new_lines.join('\n') + '\n')
      end

      private def find_insertion_point(lines : Array(String)) : Int32
        idx = lines.index(&.starts_with?("include ")) || 0
        idx + 1
      end

      private def referenced_types(klass : CodeDOM::CodeClass) : Array(String)
        refs = [] of String

        if !klass.parent_class_name.empty?
          refs << klass.parent_class_name
        end

        klass.properties.each do |prop|
          add_type_refs(prop.type, klass.name, refs)
        end

        klass.methods.each do |meth|
          add_type_refs(meth.return_type, klass.name, refs)
          meth.error_mappings.each_value do |error_type|
            add_type_refs(error_type, klass.name, refs)
          end
        end

        klass.get_child_elements(inner_only: true).each do |child|
          if child.is_a?(CodeDOM::CodeIndexer)
            add_type_refs(child.return_type.as?(CodeDOM::CodeType), klass.name, refs)
          end
        end

        refs.uniq
      end

      private def add_type_refs(type : CodeDOM::CodeType?, klass_name : String, refs : Array(String)) : Nil
        return unless type

        name = type.name
        if !name.empty? && !primitives.includes?(name.downcase) && name != klass_name
          refs << name
        end

        if type.array?
          type.generic_type_parameter_values.each do |gen_type|
            gen_name = gen_type.name
            if !gen_name.empty? && !primitives.includes?(gen_name.downcase)
              refs << gen_name
            end
          end
        end
      end

      private def primitives
        {"string", "integer", "int32", "int64", "number", "float64", "boolean", "bool", "nil", "void", "object", "array", "bytes"}
      end

      private def relative_require(from_path : String, to_path : String) : String
        from_dir = File.dirname(from_path)
        relative = Path[to_path].relative_to(from_dir).to_s
        "./" + relative.sub(/\.cr$/, "")
      end

      private def find_class(name : String, ns : CodeDOM::CodeNamespace) : CodeDOM::CodeClass?
        search_class(name, ns)
      end

      private def search_class(name : String, ns : CodeDOM::CodeNamespace) : CodeDOM::CodeClass?
        children = ns.get_child_elements(inner_only: true)
        children.each do |child|
          if child.is_a?(CodeDOM::CodeClass) && child.name == name
            return child
          elsif child.is_a?(CodeDOM::CodeNamespace)
            if found = search_class(name, child)
              return found
            end
          end
        end
        nil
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
        writer.line("require \"openapi\"")
        writer.line("require \"openapi/request_aliases\"")
        writer.blank_line
        writer.line("include OpenApi::RequestAliases")
        writer.blank_line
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
