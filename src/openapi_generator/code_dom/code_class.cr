module OpenApiGenerator
  module CodeDOM
    enum CodeClassKind
      Custom
      Model
      RequestBuilder
      QueryParameters
      ErrorModel
    end

    class CodeClass < ProprietableBlock(CodeClassKind, ProprietableBlockDeclaration)
      include ITypeDefinition
      property discriminator_property_name : String? = nil
      property discriminator_mapping : Hash(String, String) = {} of String => String
      property parent_class_name : String = ""
      property api_root_url : String = ""
      property module_wrappers : Array(String) = [] of String

      def add_child_element(child : CodeElement)
        add_range(child)
      end
    end
  end
end
