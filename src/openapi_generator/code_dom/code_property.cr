module OpenApiGenerator
  module CodeDOM
    class CodeProperty < CodeTerminalWithKind(CodePropertyKind)
      include IDocumentedElement

      property type : CodeType?
      property default_value : String = ""
      property serialization_name : String = ""
      property access : AccessModifier = AccessModifier::Public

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
    end
  end
end
