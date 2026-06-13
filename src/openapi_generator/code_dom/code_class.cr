module OpenapiGenerator
  module CodeDOM
    enum CodeClassKind
      Custom
      Model
      RequestBuilder
      QueryParameters
      ErrorModel
    end

    class CodeClass < ProprietableBlock(CodeClassKind, ProprietableBlockDeclaration)
      property discriminator_property_name : String? = nil
      property discriminator_mapping : Hash(String, String) = {} of String => String

      def add_child_element(child : CodeElement)
        add_range(child)
      end
    end
  end
end
