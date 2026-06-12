module OpenapiCr
  module CodeDOM
    abstract class CodeElement
      include ICodeElement

      property name : String = ""
      property parent : CodeElement? = nil

      def initialize(@name : String = "")
      end

      def get_namespace_depth(current_depth : Int32 = 0) : Int32
        case p = parent
        when nil
          current_depth
        else
          p.get_namespace_depth(current_depth)
        end
      end

      def get_child_elements(inner_only : Bool = false) : Array(CodeElement)
        [] of CodeElement
      end

      def get_immediate_parent_of_type(type : T.class, item : CodeElement? = nil) : CodeElement forall T
        _item = item || self
        if _item.is_a?(T)
          return _item
        end
        if _item.parent.nil?
          raise "item #{_item.name} of type #{_item.class} does not have a parent"
        end
        get_immediate_parent_of_type(type, _item.parent)
      end

      # ameba:disable Naming/PredicateName
      def is_child_of(code_element : CodeElement?, immediate_only : Bool = false) : Bool
        raise ArgumentError.new("code_element cannot be nil") if code_element.nil?
        return true if parent == code_element
        return false if immediate_only
        if p = parent
          p.is_child_of(code_element, immediate_only)
        else
          false
        end
      end

      protected def ensure_elements_are_children(*elements : ICodeElement?)
        elements.each do |element|
          next if element.nil?
          if element.parent.nil? || element.parent != self
            element.parent = self
          end
        end
      end
    end
  end
end
