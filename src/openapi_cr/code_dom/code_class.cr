module OpenapiCr
  module CodeDOM
    enum CodeClassKind
      Custom
      Model
      RequestBuilder
      QueryParameters
      ErrorModel
    end

    class CodeClass < ProprietableBlock(CodeClassKind, ProprietableBlockDeclaration)
      def add_child_element(child : CodeElement)
        add_range(child)
      end
    end
  end
end
