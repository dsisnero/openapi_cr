module OpenApiGenerator
  module Codegen
    class CodeRenderer
      @class_writer : ClassWriter
      @class_path_map : Hash(String, String)
      @class_name_to_paths : Hash(String, Array(String))
      @file_to_class_name : Hash(String, String)
      @class_to_ns : Hash(String, String)
      @models_loader_enabled : Bool
      @segmenter : PathSegmenters::CrystalPathSegmenter

      def initialize(@root_path : String, client_namespace_name : String = "ApiClient")
        @class_writer = ClassWriter.new
        @class_path_map = {} of String => String
        @class_name_to_paths = {} of String => Array(String)
        @file_to_class_name = {} of String => String
        @class_to_ns = {} of String => String
        @models_loader_enabled = false
        @segmenter = PathSegmenters::CrystalPathSegmenter.new(@root_path, client_namespace_name)
      end

      def render_namespace(ns : CodeDOM::CodeNamespace) : Array(String)
        @class_path_map.clear
        @class_name_to_paths.clear
        @file_to_class_name.clear
        @class_to_ns.clear
        paths = render_all(ns, ns.name)
        @models_loader_enabled = paths.any? do |path|
          name = @file_to_class_name[path]?
          name && (klass = find_class_in_ns(name, @class_to_ns[path]? || "", ns)) && klass.kind == CodeDOM::CodeClassKind::RequestBuilder && klass.parent_class_name.empty?
        end
        resolve_requires(paths, ns)
        paths.concat(render_query_parameter_factories(ns))
        if loader = write_models_loader(paths, ns)
          paths << loader unless loader.empty?
        end
        paths
      end

      private def ns_key_for_class(klass_name : String, ns : CodeDOM::CodeNamespace) : String
        "#{ns.name}::#{klass_name}"
      end

      private def render_all(ns : CodeDOM::CodeNamespace, current_ns_name : String) : Array(String)
        paths = [] of String
        children = ns.get_child_elements(inner_only: true)
        children.each do |child|
          if child.is_a?(CodeDOM::CodeClass)
            file_path = render_to_file(child, ns)
            ns_key = "#{current_ns_name}::#{child.name}"
            @class_path_map[ns_key] = file_path
            @class_name_to_paths[child.name] ||= [] of String
            @class_name_to_paths[child.name] << file_path
            @file_to_class_name[file_path] = child.name
            @class_to_ns[file_path] = current_ns_name
            paths << file_path
            child.get_child_elements(inner_only: true).each do |nested|
              if nested.is_a?(CodeDOM::CodeClass)
                nested_path = render_to_file(nested, ns)
                nested_ns_key = "#{current_ns_name}::#{nested.name}"
                @class_path_map[nested_ns_key] = nested_path
                @class_name_to_paths[nested.name] ||= [] of String
                @class_name_to_paths[nested.name] << nested_path
                @file_to_class_name[nested_path] = nested.name
                @class_to_ns[nested_path] = current_ns_name
                paths << nested_path
              end
            end
          elsif child.is_a?(CodeDOM::CodeEnum)
            file_path = render_to_file(child, ns)
            ns_key = "#{current_ns_name}::#{child.name}"
            @class_path_map[ns_key] = file_path
            @class_name_to_paths[child.name] ||= [] of String
            @class_name_to_paths[child.name] << file_path
            @file_to_class_name[file_path] = child.name
            @class_to_ns[file_path] = current_ns_name
            paths << file_path
          elsif child.is_a?(CodeDOM::CodeNamespace)
            child_ns_name = child.name
            paths.concat(render_all(child, child_ns_name))
          end
        end
        paths
      end

      # Kiota models query parameters as classes nested under their request
      # builder. Crystal keeps that type intact, then exposes a concise,
      # operation-specific module factory alongside the generated files.
      private def render_query_parameter_factories(root_ns : CodeDOM::CodeNamespace) : Array(String)
        paths = [] of String
        render_query_parameter_factories_in_namespace(root_ns, paths)
        paths
      end

      private def render_query_parameter_factories_in_namespace(ns : CodeDOM::CodeNamespace, paths : Array(String)) : Nil
        factories = [] of Tuple(String, CodeDOM::CodeClass, String)

        ns.classes.each do |builder|
          next unless builder.kind == CodeDOM::CodeClassKind::RequestBuilder

          builder.get_child_elements(inner_only: true).each do |child|
            next unless child.is_a?(CodeDOM::CodeClass) && child.kind == CodeDOM::CodeClassKind::QueryParameters

            query_path = @class_path_map["#{ns.name}::#{child.name}"]?
            next unless query_path
            factories << {query_factory_name(builder, child), child, query_path}
          end
        end

        unless factories.empty?
          factory_path = File.join(File.dirname(factories.first[2]), "query_parameters.cr")
          write_query_parameter_factories(factory_path, ns, factories)
          factories.each do |(_, query_class, _)|
            builder = query_class.parent.as?(CodeDOM::CodeClass)
            next unless builder
            builder_path = @class_path_map["#{ns.name}::#{builder.name}"]?
            add_factory_require(builder_path, factory_path) if builder_path
          end
          paths << factory_path
        end

        ns.namespaces.each do |child_ns|
          render_query_parameter_factories_in_namespace(child_ns, paths)
        end
      end

      private def write_query_parameter_factories(
        path : String,
        ns : CodeDOM::CodeNamespace,
        factories : Array(Tuple(String, CodeDOM::CodeClass, String)),
      ) : Nil
        modules = factories.first[1].module_wrappers
        modules = module_segments_for_ns(ns) if modules.empty?

        File.open(path, "w") do |file|
          writer = LanguageWriter.new(file)
          write_preamble(writer, ns)
          query_paths = factories.map(&.[2])
          query_paths.uniq!
          query_paths.sort!
          query_paths.each do |query_path|
            writer.line(%(require "#{relative_require(path, query_path)}"))
          end
          writer.blank_line

          modules.each { |module_name| writer.start_block("module #{module_name}") }
          factories.sort_by(&.[0]).each do |(method_name, query_class, _)|
            writer.start_block("def self.#{method_name} : #{query_class.name}")
            writer.line("#{query_class.name}.new")
            writer.close_block
            writer.blank_line
          end
          modules.reverse_each { |module_name| writer.close_block("end # module #{module_name}") }
        end
      end

      private def query_factory_name(builder : CodeDOM::CodeClass, query_class : CodeDOM::CodeClass) : String
        prefix = builder.name
        suffix = "QueryParameters"
        operation_name = query_class.name
          .sub(/^#{Regex.escape(prefix)}/, "")
          .sub(/#{suffix}$/, "")
        "#{to_snake_case(operation_name)}_query_parameters"
      end

      private def add_factory_require(builder_path : String, factory_path : String) : Nil
        require_line = %(require "#{relative_require(builder_path, factory_path)}")
        content = File.read(builder_path)
        return if content.includes?(require_line)

        lines = content.lines
        insert_at = find_insertion_point(lines)
        File.write(builder_path, (lines[0...insert_at] + [require_line, ""] + lines[insert_at..]).join('\n') + '\n')
      end

      private def to_snake_case(name : String) : String
        String.build do |result|
          name.each_char_with_index do |char, index|
            result << '_' if index > 0 && char.uppercase? && !name[index - 1].uppercase?
            result << char.downcase
          end
        end
      end

      private def resolve_requires(paths : Array(String), ns : CodeDOM::CodeNamespace) : Nil
        return if @class_path_map.empty?

        sorted = sort_by_inheritance_depth(paths, ns)
        sorted.each do |file_path|
          insert_requires(file_path, ns)
        end
      end

      private def sort_by_inheritance_depth(paths : Array(String), ns : CodeDOM::CodeNamespace) : Array(String)
        depths = {} of String => Int32
        paths.each do |file_path|
          klass_name = @file_to_class_name[file_path]?
          next unless klass_name
          current_ns_name = @class_to_ns[file_path]?
          klass = find_class_in_ns(klass_name, current_ns_name || "", ns)
          depths[file_path] = klass ? inheritance_depth(klass, ns) : 0
        end
        paths.sort_by { |file_path| -depths[file_path] }
      end

      private def inheritance_depth(klass : CodeDOM::CodeClass, ns : CodeDOM::CodeNamespace) : Int32
        depth = 0
        parent_name = klass.parent_class_name
        ns_name = klass_namespace_name(klass) || ""
        while !parent_name.empty?
          depth += 1
          break if depth > 20
          parent_klass = find_class_in_ns(parent_name, ns_name, ns)
          break unless parent_klass
          parent_name = parent_klass.parent_class_name
        end
        depth
      end

      private def insert_requires(file_path : String, ns : CodeDOM::CodeNamespace) : Nil
        class_name = @file_to_class_name[file_path]?
        return unless class_name

        current_ns_name = @class_to_ns[file_path]? || ""

        klass = find_class_in_ns(class_name, current_ns_name, ns)
        return unless klass

        references = referenced_types_with_ns(klass)
        return if references.empty?

        require_lines = references.compact_map do |(ref_name, ref_ns)|
          next if @models_loader_enabled && klass.kind == CodeDOM::CodeClassKind::Model
          target_path = resolve_type_path_by_ns(ref_name, ref_ns, current_ns_name, ns)
          next unless target_path
          next if direct_derived_type?(klass, target_path, ns)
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

      private def write_models_loader(paths : Array(String), root_ns : CodeDOM::CodeNamespace) : String
        root_path = paths.find do |path|
          name = @file_to_class_name[path]?
          name && (klass = find_class_in_ns(name, @class_to_ns[path]? || "", root_ns)) && klass.kind == CodeDOM::CodeClassKind::RequestBuilder && klass.parent_class_name.empty?
        end
        return "" unless root_path

        models = paths.select do |path|
          namespace_name = @class_to_ns[path]? || ""
          namespace_name == "Models" || namespace_name.ends_with?(".Models")
        end
        loader = File.join(File.dirname(root_path), "models.cr")
        ordered = models.sort_by do |path|
          if name = @file_to_class_name[path]?
            klass = find_class_in_ns(name, @class_to_ns[path]? || "", root_ns)
            klass ? inheritance_depth(klass, root_ns) : 0
          else
            0
          end
        end
        File.write(loader, ordered.map { |path| %(require "#{relative_require(loader, path)}") }.join('\n') + '\n')
        content = File.read(root_path)
        unless content.includes?("require \"./models\"")
          File.write(root_path, content.sub("include OpenApi::RequestAliases", "include OpenApi::RequestAliases\nrequire \"./models\""))
        end
        loader
      end

      private def find_class_in_ns(name : String, ns_name : String, root_ns : CodeDOM::CodeNamespace) : CodeDOM::CodeClass?
        target_ns = if ns_name.empty?
                      root_ns
                    else
                      root_ns.find_namespace_by_name(ns_name)
                    end
        return nil unless target_ns

        children = target_ns.get_child_elements(inner_only: true)
        children.each do |child|
          if child.is_a?(CodeDOM::CodeClass)
            return child if child.name == name
            if nested = find_nested_class(child, name)
              return nested
            end
          end
        end
        nil
      end

      private def find_nested_class(parent : CodeDOM::CodeClass, name : String) : CodeDOM::CodeClass?
        parent.get_child_elements(inner_only: true).each do |child|
          next unless child.is_a?(CodeDOM::CodeClass)
          return child if child.name == name
          if nested = find_nested_class(child, name)
            return nested
          end
        end
        nil
      end

      # Crystal requires are evaluated before the current file's class body.
      # Keep the derived-to-base import, but avoid loading a direct subtype
      # from its base class; that would create an eager require cycle.
      private def direct_derived_type?(source : CodeDOM::CodeClass, target_path : String, root_ns : CodeDOM::CodeNamespace) : Bool
        target_name = @file_to_class_name[target_path]?
        return false unless target_name
        target_ns = @class_to_ns[target_path]? || ""
        target = find_class_in_ns(target_name, target_ns, root_ns)
        !!(target && target.parent_class_name == source.name)
      end

      private def referenced_types_with_ns(klass : CodeDOM::CodeClass) : Array(Tuple(String, String))
        refs = [] of Tuple(String, String)

        if !klass.parent_class_name.empty?
          refs << {klass.parent_class_name, ""}
        end

        klass.properties.each do |prop|
          add_type_ref_with_ns(prop.type.as?(CodeDOM::CodeType), klass, refs)
        end

        klass.methods.each do |meth|
          add_type_ref_with_ns(meth.return_type.as?(CodeDOM::CodeType), klass, refs)
          meth.error_mappings.each_value do |error_type|
            add_type_ref_with_ns(error_type.as?(CodeDOM::CodeType), klass, refs)
          end
        end

        klass.get_child_elements(inner_only: true).each do |child|
          if child.is_a?(CodeDOM::CodeIndexer)
            add_type_ref_with_ns(child.return_type.as?(CodeDOM::CodeType), klass, refs)
          elsif child.is_a?(CodeDOM::CodeClass) && child.kind == CodeDOM::CodeClassKind::QueryParameters
            refs << {child.name, klass_namespace_name(klass) || ""}
          end
        end

        refs.uniq
      end

      private def add_type_ref_with_ns(type : CodeDOM::CodeType?, klass : CodeDOM::CodeClass, refs : Array(Tuple(String, String))) : Nil
        return unless type
        name = type.name
        return if name.empty?

        type_ns = type.namespace_name
        if type_ns.empty?
          return if name == klass.name && type_ns.empty?
        end

        refs << {name, type_ns} unless primitives.includes?(name.downcase)

        if type.collection?
          type.generic_type_parameter_values.each do |gen_type|
            gen_name = gen_type.name
            if !gen_name.empty? && !primitives.includes?(gen_name.downcase)
              refs << {gen_name, gen_type.namespace_name}
            end
          end
        end
      end

      private def resolve_type_path_by_ns(ref_name : String, ref_ns : String, current_ns_name : String, root_ns : CodeDOM::CodeNamespace) : String?
        if !ref_ns.empty?
          ns_key = "#{ref_ns}::#{ref_name}"
          if path = @class_path_map[ns_key]?
            return path
          end
        else
          root_key = "#{root_ns.name}::#{ref_name}"
          if path = @class_path_map[root_key]?
            return path
          end
        end

        resolve_type_path(ref_name, current_ns_name, root_ns)
      end

      private def resolve_type_path(ref_name : String, current_ns_name : String, root_ns : CodeDOM::CodeNamespace) : String?
        paths = @class_name_to_paths[ref_name]?
        return nil unless paths

        if paths.size == 1
          return paths.first
        end

        current_ns = if current_ns_name.empty?
                       root_ns
                     else
                       root_ns.find_namespace_by_name(current_ns_name) || root_ns
                     end

        # Try to resolve by checking direct class children (skip self)
        if found_path = find_in_child_namespaces(ref_name, current_ns, exclude_self: true)
          return found_path
        end

        closest_ns = find_closest_parent_ns_class(ref_name, current_ns, root_ns)
        closest_ns || paths.first
      end

      private def find_in_child_namespaces(class_name : String, ns : CodeDOM::CodeNamespace, exclude_self : Bool = false) : String?
        queue = [ns]
        is_first = true

        while !queue.empty?
          current = queue.shift

          children = current.get_child_elements(inner_only: true)
          sub_ns = [] of CodeDOM::CodeNamespace

          children.each do |child|
            if child.is_a?(CodeDOM::CodeClass) && child.name == class_name
              next if is_first && exclude_self
              child_ns_key = "#{current.name}::#{class_name}"
              return @class_path_map[child_ns_key]?
            elsif child.is_a?(CodeDOM::CodeNamespace)
              sub_ns << child
            end
          end

          sub_ns.each { |ns_child| queue << ns_child }
          is_first = false
        end

        nil
      end

      private def find_closest_parent_ns_class(class_name : String, ns : CodeDOM::CodeNamespace, root_ns : CodeDOM::CodeNamespace) : String?
        current = ns
        loop do
          children = current.get_child_elements(inner_only: true)
          children.each do |child|
            if child.is_a?(CodeDOM::CodeNamespace)
              if found = find_in_child_namespaces(class_name, child)
                return found
              end
            end
          end
          break unless (p = current.parent) && p.is_a?(CodeDOM::CodeNamespace)
          current = p
        end
        nil
      end

      private def find_insertion_point(lines : Array(String)) : Int32
        idx = lines.index(&.starts_with?("include ")) || 0
        idx + 1
      end

      private def referenced_types(klass : CodeDOM::CodeClass) : Array(String)
        refs = [] of String
        klass_ns = klass_namespace_name(klass)

        if !klass.parent_class_name.empty?
          refs << klass.parent_class_name
        end

        klass.properties.each do |prop|
          add_type_refs(prop.type.as?(CodeDOM::CodeType), klass.name, klass_ns, refs)
        end

        klass.methods.each do |meth|
          add_type_refs(meth.return_type.as?(CodeDOM::CodeType), klass.name, klass_ns, refs)
          meth.error_mappings.each_value do |error_type|
            add_type_refs(error_type.as?(CodeDOM::CodeType), klass.name, klass_ns, refs)
          end
        end

        klass.get_child_elements(inner_only: true).each do |child|
          if child.is_a?(CodeDOM::CodeIndexer)
            add_type_refs(child.return_type.as?(CodeDOM::CodeType), klass.name, klass_ns, refs)
          end
        end

        refs.uniq
      end

      private def klass_namespace_name(klass : CodeDOM::CodeClass) : String?
        p = klass.parent
        p.is_a?(CodeDOM::CodeNamespace) ? p.as(CodeDOM::CodeNamespace).name : nil
      end

      private def add_type_refs(type : CodeDOM::CodeType?, klass_name : String, klass_ns : String?, refs : Array(String)) : Nil
        return unless type

        name = type.name
        return if name.empty? || primitives.includes?(name.downcase)

        type_ns = type.namespace_name
        if name == klass_name && (type_ns.empty? || type_ns == klass_ns)
          return
        end

        refs << name

        if type.collection?
          type.generic_type_parameter_values.each do |gen_type|
            gen_name = gen_type.name
            if !gen_name.empty? && !primitives.includes?(gen_name.downcase)
              refs << gen_name
            end
          end
        end
      end

      private def primitives
        {"string", "integer", "int32", "int64", "number", "float64", "boolean", "bool", "nil", "void", "object", "array", "bytes", "multipartbody"}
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

      private def module_segments_for_ns(ns : CodeDOM::CodeNamespace) : Array(String)
        ns_name = ns.name
        return [] of String if ns_name.empty?

        segments = ns_name.split('.', remove_empty: true)

        if !segments.empty? && segments[0] == @segmenter.client_namespace_name
          segments = segments[1..]
        end

        return [] of String if segments.empty?

        segments.map { |segment| to_pascal_case(segment) }
      end

      private def to_pascal_case(str : String) : String
        str.split('_').map { |part| part.empty? ? part : part[0].upcase + part[1..] }.join
      end

      def render_to_file(
        element : CodeDOM::CodeElement,
        ns : CodeDOM::CodeNamespace,
      ) : String
        path = compute_path(ns, element)
        Dir.mkdir_p(File.dirname(path))

        modules = if element.is_a?(CodeDOM::CodeClass)
                    element.module_wrappers
                  else
                    module_segments_for_ns(ns)
                  end

        File.open(path, "w") do |file|
          writer = LanguageWriter.new(file)
          write_preamble(writer, ns)

          modules.each do |mod_name|
            writer.start_block("module #{mod_name}")
          end

          write_element(element, writer, ns_name: ns.name)

          modules.reverse_each do |mod_name|
            writer.close_block("end # module #{mod_name}")
          end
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

      def write_element(element : CodeDOM::CodeElement, writer : LanguageWriter, *, ns_name : String = "") : Nil
        case element
        when CodeDOM::CodeClass
          @class_writer.write(writer, element, current_ns_name: ns_name)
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
        @segmenter.get_path(ns, element)
      end
    end
  end
end
