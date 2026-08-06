module OpenApiGenerator
  module CodeDOM
    class CodeUsing < CodeElement
      property alias_value : String = ""

      @erasable : Bool = false

      def erasable? : Bool
        @erasable
      end

      def erasable=(value : Bool)
        @erasable = value
      end

      @declaration : CodeType? = nil

      def declaration : CodeType?
        @declaration
      end

      def declaration=(value : CodeType?)
        ensure_elements_are_children(value)
        @declaration = value
      end

      def external? : Bool
        if decl = declaration
          decl.responds_to?(:external?) ? decl.external? : true
        else
          true
        end
      end

      def clone : CodeUsing
        copy = CodeUsing.new(name: name)
        copy.declaration = declaration.try(&.clone)
        copy.alias_value = alias_value
        copy.erasable = erasable?
        copy.parent = parent
        copy
      end
    end
  end
end
