module OpenapiGenerator
  module CodeDOM
    class CodeEnumOption < CodeElement
      include IDocumentedElement

      property serialization_name : String = ""
      @documentation : CodeDocumentation

      def initialize(name : String = "")
        super(name)
        @documentation = CodeDocumentation.new
      end

      def documentation : CodeDocumentation
        @documentation
      end

      def name_escaped? : Bool
        !serialization_name.empty?
      end

      def wire_name : String
        name_escaped? ? serialization_name : name
      end

      def symbol_name : String
        name_escaped? ? serialization_name : name
      end
    end
  end
end
