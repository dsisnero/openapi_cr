module OpenApiGenerator
  module CodeDOM
    class CodeProperty < CodeTerminalWithKind(CodePropertyKind)
      include IDocumentedElement
      include IDeprecableElement

      property type : CodeType?
      property default_value : String = ""
      property serialization_name : String = ""
      property access : AccessModifier = AccessModifier::Public
      property deprecation : DeprecationInformation? = nil
      property original_property_from_base_type : CodeProperty? = nil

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

      def wire_name : String
        serialization_name.empty? ? name : serialization_name
      end

      def name_escaped? : Bool
        !serialization_name.empty?
      end

      def exists_in_base_type? : Bool
        !original_property_from_base_type.nil?
      end
    end
  end
end
