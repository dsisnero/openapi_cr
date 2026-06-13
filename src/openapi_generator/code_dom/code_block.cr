module OpenapiGenerator
  module CodeDOM
    class CodeBlock < CodeElement
      include IBlock

      @_start_block : BlockDeclaration
      @_end_block : BlockEnd
      @inner_child_elements = {} of String => CodeElement

      def initialize(@name : String = "")
        @_start_block = BlockDeclaration.new
        @_end_block = BlockEnd.new
        super
        @_start_block.parent = self
        @_end_block.parent = self
      end

      def start_block : BlockDeclaration
        @_start_block
      end

      def end_block : BlockEnd
        @_end_block
      end

      def get_child_elements(inner_only : Bool = false) : Array(CodeElement)
        if inner_only
          @inner_child_elements.values.to_a
        else
          [start_block, end_block] + @inner_child_elements.values.to_a
        end
      end

      def rename_child_element(old_name : String, new_name : String)
        if element = @inner_child_elements.delete(old_name)
          element.name = new_name
          add_range(element)
        else
          raise "the element to rename was not found #{old_name}"
        end
      end

      def remove_child_element(*elements : ICodeElement)
        return if elements.empty?
        remove_child_element_by_name(*elements.map(&.name))
      end

      def remove_child_element_by_name(*names : String)
        return if names.empty?
        names.each { |name| @inner_child_elements.delete(name) }
      end

      def remove_usings_by_declaration_name(*names : String)
        start_block.remove_usings_by_declaration_name(*names)
      end

      def add_using(*code_usings : CodeUsing)
        start_block.add_usings(*code_usings)
      end

      def usings : Array(CodeUsing)
        start_block.usings
      end

      def find_child_by_name(child_name : String, find_in_child_elements : Bool = true) : ICodeElement?
        max_depth = find_in_child_elements ? UInt32::MAX : 1u32
        find_child_by_name(child_name, max_depth)
      end

      def find_child_by_name(child_name : String, max_depth : UInt32) : ICodeElement?
        raise ArgumentError.new("child_name cannot be empty") if child_name.empty?
        return nil if @inner_child_elements.empty?

        if (result = @inner_child_elements[child_name]?) && result.is_a?(ICodeElement)
          return result
        end
        return nil if max_depth == 0

        new_depth = max_depth - 1
        @inner_child_elements.each_value do |child|
          if child.is_a?(IBlock)
            child_result = child.find_child_by_name(child_name, new_depth)
            return child_result if child_result
          end
        end
        nil
      end

      def find_children_by_name(child_name : String) : Array(ICodeElement)
        raise ArgumentError.new("child_name cannot be empty") if child_name.empty?
        result = [] of ICodeElement

        if immediate = self.find_child_by_name(child_name, max_depth: 0u32)
          result << immediate
        end
        @inner_child_elements.each_value do |child|
          if child.is_a?(IBlock)
            result.concat(child.find_children_by_name(child_name))
          end
        end
        result
      end

      protected def add_range(*elements : CodeElement) : Array(CodeElement)
        return [] of CodeElement if elements.empty?
        ensure_elements_are_children(*elements)
        result = [] of CodeElement
        elements.each do |element|
          if existing = @inner_child_elements[element.name]?
            result << handle_duplicated_element(element, existing)
          else
            @inner_child_elements[element.name] = element
            result << element
          end
        end
        result
      end

      private def handle_duplicated_element(element : CodeElement, returned_value : CodeElement) : CodeElement
        if returned_value == element
          return element
        end
        raise "duplicate element with name #{returned_value.name} and type #{returned_value.class}"
      end
    end
  end
end
