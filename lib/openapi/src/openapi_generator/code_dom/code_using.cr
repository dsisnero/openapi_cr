module OpenApiGenerator
  module CodeDOM
    class CodeUsing < CodeElement
      property declaration : CodeType?
      property alias_value : String = ""

      @erasable : Bool = false

      def erasable? : Bool
        @erasable
      end

      def erasable=(value : Bool)
        @erasable = value
      end

      def external? : Bool
        if decl = declaration
          decl.responds_to?(:external?) ? decl.external? : true
        else
          true
        end
      end
    end
  end
end
