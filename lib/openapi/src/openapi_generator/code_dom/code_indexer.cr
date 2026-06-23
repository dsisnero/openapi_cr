module OpenApiGenerator
  module CodeDOM
    class CodeIndexer < CodeTerminal
      include IDocumentedElement

      @return_type : CodeTypeBase?
      @index_parameter : CodeParameter?
      @documentation : CodeDocumentation
      @is_legacy_indexer : Bool = false

      property path_segment : String = ""

      def initialize(name : String = "")
        @documentation = CodeDocumentation.new
        super(name)
      end

      def documentation : CodeDocumentation
        @documentation
      end

      def return_type : CodeTypeBase?
        @return_type
      end

      def return_type=(value : CodeTypeBase?)
        if value
          ensure_elements_are_children(value)
        end
        @return_type = value
      end

      def index_parameter : CodeParameter?
        @index_parameter
      end

      def index_parameter=(value : CodeParameter?)
        if value
          ensure_elements_are_children(value)
        end
        @index_parameter = value
      end

      def legacy_indexer? : Bool
        @is_legacy_indexer
      end

      def legacy_indexer=(value : Bool)
        @is_legacy_indexer = value
      end
    end
  end
end
