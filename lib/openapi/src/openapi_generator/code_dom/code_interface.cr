module OpenApiGenerator
  module CodeDOM
    enum CodeInterfaceKind
      Custom
      Model
      QueryParameters
      RequestBuilder
    end

    class InterfaceDeclaration < ProprietableBlockDeclaration
    end

    class CodeInterface < ProprietableBlock(CodeInterfaceKind, InterfaceDeclaration)
    end
  end
end
