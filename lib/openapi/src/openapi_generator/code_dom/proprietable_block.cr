module OpenApiGenerator
  module CodeDOM
    module IProprietableBlock
      include ICodeElement
    end

    class ProprietableBlockDeclaration < BlockDeclaration
      @implements : Hash(String, CodeType)

      def initialize(name : String = "")
        super(name)
        @implements = {} of String => CodeType
      end

      def implements : Array(CodeType)
        @implements.values.sort_by!(&.name)
      end

      def add_implements(*types : CodeType)
        types.each do |type|
          raise ArgumentError.new("type cannot be nil") if type.nil?
          ensure_elements_are_children(type)
          @implements[type.name] = type
        end
      end

      def find_implement_by_name(name : String) : CodeType?
        raise ArgumentError.new("name cannot be empty") if name.empty?
        @implements[name]?
      end

      def replace_implement_by_name(old_name : String, new_name : String)
        raise ArgumentError.new("new_name cannot be empty") if new_name.empty?
        if impl = find_implement_by_name(old_name)
          remove_implements(impl)
          impl.name = new_name
          add_implements(impl)
        end
      end

      def remove_implements(*types : CodeType)
        types.each do |type|
          raise ArgumentError.new("type cannot be nil") if type.nil?
          @implements.delete(type.name)
        end
      end
    end

    abstract class ProprietableBlock(TBlockKind, TBlockDeclaration) < CodeBlock
      include IDocumentedElement

      @documentation : CodeDocumentation
      @kind : TBlockKind

      def initialize(name : String = "")
        @kind = TBlockKind.new(0)
        super()
        @documentation = CodeDocumentation.new
        self.name = name
      end

      def documentation : CodeDocumentation
        @documentation
      end

      def name=(value : String)
        super(value)
        start_block.name = value
      end

      def kind : TBlockKind
        @kind
      end

      def kind=(value : TBlockKind)
        @kind = value
      end

      def of_kind?(kind : TBlockKind, *kinds) : Bool
        @kind == kind || kinds.any? { |k| k == @kind }
      end

      def add_property(property1 : CodeProperty, *properties) : Array(CodeProperty)
        add_range(property1, *properties).map(&.as(CodeProperty))
      end

      def remove_properties_of_kind(kind : CodePropertyKind, *kinds)
        to_remove = properties.select { |prop| prop.of_kind?(kind, *kinds) } # ameba:disable Style/VerboseBlock
        to_remove.each { |prop| remove_child_element(prop) }
      end

      def get_property_of_kind(kind : CodePropertyKind, *kinds) : CodeProperty?
        properties.find { |prop| prop.of_kind?(kind, *kinds) } # ameba:disable Style/VerboseBlock
      end

      def properties : Array(CodeProperty)
        get_child_elements(inner_only: true).select(CodeProperty).sort_by!(&.name)
      end

      def unordered_properties : Array(CodeProperty)
        get_child_elements(inner_only: true).select(CodeProperty)
      end

      def methods : Array(CodeMethod)
        get_child_elements(inner_only: true).select(CodeMethod).sort_by!(&.name)
      end

      def unordered_methods : Array(CodeMethod)
        get_child_elements(inner_only: true).select(CodeMethod)
      end

      def inner_classes : Array(CodeClass)
        get_child_elements(inner_only: true).select(CodeClass).sort_by!(&.name)
      end

      def contains_member?(name : String) : Bool
        get_child_elements(inner_only: true).any? { |elem| elem.name == name }
      end

      def add_method(method1 : CodeMethod, *methods) : Array(CodeMethod)
        add_range(method1, *methods).map(&.as(CodeMethod))
      end
    end
  end
end
