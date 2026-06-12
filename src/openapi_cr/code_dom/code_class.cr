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
    end
  end
end
