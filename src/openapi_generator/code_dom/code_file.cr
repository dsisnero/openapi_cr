module OpenapiGenerator
  module CodeDOM
    class CodeFileDeclaration < ProprietableBlockDeclaration
    end

    class CodeFileBlockEnd < BlockEnd
    end

    class CodeFile < CodeBlock
      def interfaces : Array(CodeInterface)
        get_child_elements(inner_only: true).select(CodeInterface).sort_by!(&.name)
      end

      def classes : Array(CodeClass)
        get_child_elements(inner_only: true).select(CodeClass).sort_by!(&.name)
      end

      def enums : Array(CodeEnum)
        get_child_elements(inner_only: true).select(CodeEnum).sort_by!(&.name)
      end

      def constants : Array(CodeConstant)
        get_child_elements(inner_only: true).select(CodeConstant).sort_by!(&.name)
      end
    end
  end
end
