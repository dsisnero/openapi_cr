module OpenapiCr
  module CodeDOM
    class CodeDocumentation
      property description_template : String = ""
      property documentation_label : String = ""

      @description_available : Bool = false
      @external_documentation_available : Bool = false

      def description_available? : Bool
        @description_available
      end

      def description_available=(value : Bool)
        @description_available = value
      end

      def external_documentation_available? : Bool
        @external_documentation_available
      end

      def external_documentation_available=(value : Bool)
        @external_documentation_available = value
      end

      @type_references : Hash(String, CodeTypeBase)

      def initialize(type_references : Hash(String, CodeTypeBase)? = nil)
        @type_references = type_references ? type_references.dup : {} of String => CodeTypeBase
      end

      def type_references : Hash(String, CodeTypeBase)
        @type_references
      end
    end
  end
end
