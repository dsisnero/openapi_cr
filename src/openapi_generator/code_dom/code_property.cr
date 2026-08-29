module OpenApiGenerator
  module CodeDOM
    class CodeProperty < CodeTerminalWithKind(CodePropertyKind)
      include IDocumentedElement
      include IDeprecableElement

      property default_value : String = ""
      property serialization_name : String = ""
      property access : AccessModifier = AccessModifier::Public
      property? read_only : Bool = false
      property? write_only : Bool = false
      property deprecation : DeprecationInformation? = nil
      property original_property_from_base_type : CodeProperty? = nil

      @type : CodeTypeBase? = nil

      @required : Bool = false

      def required? : Bool
        @required
      end

      def required=(value : Bool)
        @required = value
      end

      @documentation : CodeDocumentation

      def initialize(name : String = "", kind : CodePropertyKind = CodePropertyKind::Custom)
        super(name: name, kind: kind)
        @documentation = CodeDocumentation.new
      end

      def documentation : CodeDocumentation
        @documentation
      end

      def documentation=(value : CodeDocumentation)
        @documentation = value
      end

      def type : CodeTypeBase?
        @type
      end

      def type=(value : CodeTypeBase?)
        ensure_elements_are_children(value)
        @type = value
      end

      def wire_name : String
        serialization_name.empty? ? name : serialization_name
      end

      def name_escaped? : Bool
        !serialization_name.empty?
      end

      def exists_in_base_type? : Bool
        !original_property_from_base_type.nil?
      end

      def clone : CodeProperty
        copy = CodeProperty.new(name: name, kind: kind)
        copy.type = type.try(&.clone)
        copy.default_value = default_value
        copy.documentation = documentation.clone
        copy.serialization_name = serialization_name
        copy.access = access
        copy.read_only = read_only?
        copy.write_only = write_only?
        copy.required = required?
        copy.original_property_from_base_type = original_property_from_base_type.try(&.clone)
        copy.deprecation = deprecation
        copy.parent = parent
        copy
      end
    end
  end
end
