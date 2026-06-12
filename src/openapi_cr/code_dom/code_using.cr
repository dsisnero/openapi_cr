module OpenapiCr
  module CodeDOM
    class CodeUsing < CodeElement
      property declaration : CodeType?
      property alias_value : String = ""

      # ameba:disable Naming/QueryBoolMethods
      property is_erasable : Bool = false

      # ameba:disable Naming/PredicateName
      def is_external : Bool
        if decl = declaration
          decl.responds_to?(:is_external) ? decl.is_external : true
        else
          true
        end
      end
    end
  end
end
