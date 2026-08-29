module OpenApiGenerator
  module CodeDOM
    class CodeNamespace < CodeBlock
      include IDocumentedElement

      NAMESPACE_NAME_SEPARATOR = '.'

      @documentation : CodeDocumentation

      def initialize(name : String = "")
        super()
        @documentation = CodeDocumentation.new
        @name = name
        start_block.name = name
      end

      def self.init_root_namespace : CodeNamespace
        CodeNamespace.new(name: "")
      end

      def documentation : CodeDocumentation
        @documentation
      end

      def name=(value : String)
        @name = value
        start_block.name = value
      end

      def name : String
        @name
      end

      def get_namespace_depth(current_depth : Int32 = 0) : Int32
        case p = parent
        when CodeNamespace
          p.get_namespace_depth(1 + current_depth)
        when nil
          current_depth
        else
          p.get_namespace_depth(current_depth)
        end
      end

      def root_namespace : CodeNamespace
        case p = parent
        when CodeNamespace
          p.root_namespace
        else
          self
        end
      end

      def parent_of?(child_namespace : CodeNamespace) : Bool
        return false if self == child_namespace
        child_namespace.name.starts_with?("#{name}#{NAMESPACE_NAME_SEPARATOR}")
      end

      def depth : Int32
        case parent
        when CodeNamespace
          parent.as(CodeNamespace).depth + 1
        else
          0
        end
      end

      def find_namespace_by_name(ns_name : String, find_in_child_elements : Bool = false) : CodeNamespace?
        raise ArgumentError.new("ns_name cannot be empty") if ns_name.empty?
        return self if ns_name == name

        if find_in_child_elements
          result = find_child_by_name(ns_name, find_in_child_elements: false)
          return result.as(CodeNamespace) if result && result.is_a?(CodeNamespace)
        end

        children = get_child_elements(inner_only: true).select(CodeNamespace)
        children.each do |child_ns|
          found = child_ns.find_namespace_by_name(ns_name)
          return found if found
        end
        nil
      end

      def add_namespace(namespace_name : String) : CodeNamespace
        raise ArgumentError.new("namespace_name cannot be empty") if namespace_name.empty?

        segments = namespace_name.split(NAMESPACE_NAME_SEPARATOR, remove_empty: true)
        current = root_namespace
        last_present_index = 0

        while last_present_index < segments.size
          prefix = segments[0...last_present_index + 1].join(NAMESPACE_NAME_SEPARATOR)
          found = current.find_namespace_by_name(prefix)
          if found
            current = found
            last_present_index += 1
          else
            break
          end
        end

        segments[last_present_index..].each do |child_segment|
          new_name = if current.name.empty?
                       child_segment
                     else
                       "#{current.name}#{NAMESPACE_NAME_SEPARATOR}#{child_segment}"
                     end
          new_ns = CodeNamespace.new(name: new_name)
          new_ns.parent = current
          current.add_range(new_ns)
          current = new_ns
        end

        current
      end

      def find_or_add_namespace(ns_name : String) : CodeNamespace
        find_namespace_by_name(ns_name) || add_namespace(ns_name)
      end

      def add_class(klass : CodeClass, *classes) : Array(CodeClass)
        ensure_elements_are_children(klass, *classes)
        all = [klass] + classes.to_a
        result = [] of CodeClass
        all.each do |cls|
          if existing = @inner_child_elements[cls.name]?
            if existing.is_a?(CodeClass)
              result << existing.as(CodeClass)
            else
              @inner_child_elements[cls.name] = cls
              result << cls
            end
          else
            @inner_child_elements[cls.name] = cls
            result << cls
          end
        end
        result
      end

      def add_enum(enum_def : CodeEnum, *enums) : Array(CodeEnum)
        ensure_elements_are_children(enum_def, *enums)
        all = [enum_def] + enums.to_a
        result = [] of CodeEnum
        all.each do |e|
          if existing = @inner_child_elements[e.name]?
            if existing.is_a?(CodeEnum)
              result << existing.as(CodeEnum)
            end
          else
            @inner_child_elements[e.name] = e
            result << e
          end
        end
        result
      end

      def classes : Array(CodeClass)
        get_child_elements(inner_only: true).select(CodeClass)
      end

      def enums : Array(CodeEnum)
        get_child_elements(inner_only: true).select(CodeEnum)
      end

      def namespaces : Array(CodeNamespace)
        get_child_elements(inner_only: true).select(CodeNamespace)
      end

      def update_references_to_renamed_classes(renames : Hash(String, String)) : Nil
        update_type_references(self, renames)
      end

      private def update_type_references(ns : CodeNamespace, renames : Hash(String, String)) : Nil
        ns.classes.each do |klass|
          if renames.has_key?(klass.parent_class_name)
            klass.parent_class_name = renames[klass.parent_class_name]
          end

          klass.discriminator_mapping.each do |key, value|
            if renames.has_key?(value)
              klass.discriminator_mapping[key] = renames[value]
            end
          end

          klass.properties.each do |prop|
            update_code_type(prop.type.as?(CodeType), renames)
          end

          klass.methods.each do |method|
            update_code_type(method.return_type.as?(CodeType), renames)
            method.parameters.each do |param|
              if ct = param.type.as?(CodeType)
                update_code_type(ct, renames)
              end
            end
          end

          klass.get_child_elements(inner_only: true).each do |element|
            if element.is_a?(CodeIndexer)
              update_code_type(element.return_type.as?(CodeType), renames)
            end
          end
        end

        ns.namespaces.each do |child_ns|
          update_type_references(child_ns, renames)
        end
      end

      private def update_code_type(type : CodeType?, renames : Hash(String, String)) : Nil
        return unless type
        if renames.has_key?(type.name)
          type.name = renames[type.name]
        end
        type.generic_type_parameter_values.each do |gen_type|
          update_code_type(gen_type, renames)
        end
      end
    end
  end
end
