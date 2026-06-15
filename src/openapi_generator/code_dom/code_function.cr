module OpenApiGenerator
  module CodeDOM
    class CodeFunction < CodeBlock
      @original_local_method : CodeMethod
      @original_method_parent_class : CodeClass?

      def initialize(method : CodeMethod)
        raise "original method must be static" unless method.static?
        raise "original method must be a member of a class" unless method.parent.is_a?(CodeClass)
        @original_local_method = method
        @original_method_parent_class = method.parent.as(CodeClass?)
        super()
        ensure_elements_are_children(method)
      end

      def name : String
        @original_local_method.name
      end

      def name=(value : String)
        @original_local_method.name = value
      end

      def original_local_method : CodeMethod
        @original_local_method
      end

      def original_method_parent_class : CodeClass?
        @original_method_parent_class
      end
    end
  end
end
