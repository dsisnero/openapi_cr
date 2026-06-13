module OpenapiGenerator
  module CodeDOM
    enum CodeConstantKind
      QueryParametersMapper
      EnumObject
      UriTemplate
      NavigationMetadata
      RequestsMetadata
    end

    class CodeConstant < CodeTerminalWithKind(CodeConstantKind)
      include IDocumentedElement

      property uri_template : String?
      property original_code_element : CodeElement?
      @start_block : BlockDeclaration
      @documentation : CodeDocumentation

      def initialize(name : String = "", kind : CodeConstantKind = CodeConstantKind::QueryParametersMapper)
        @start_block = BlockDeclaration.new
        @documentation = CodeDocumentation.new
        super(name: name, kind: kind)
        @start_block.parent = self
      end

      def start_block : BlockDeclaration
        @start_block
      end

      def add_using(*code_usings : CodeUsing)
        @start_block.add_usings(*code_usings)
      end

      def documentation : CodeDocumentation
        @documentation
      end
    end
  end
end
