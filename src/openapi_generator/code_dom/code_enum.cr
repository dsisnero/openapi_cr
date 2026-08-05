module OpenApiGenerator
  module CodeDOM
    class CodeEnum < CodeBlock
      include IDocumentedElement
      include ITypeDefinition

      property access : AccessModifier = AccessModifier::Public

      @documentation : CodeDocumentation
      @options_queue : Array(CodeEnumOption)
      @flags : Bool = false
      @enum_object : CodeConstant?

      def initialize(name : String = "")
        super(name)
        @documentation = CodeDocumentation.new
        @options_queue = [] of CodeEnumOption
      end

      def documentation : CodeDocumentation
        @documentation
      end

      def flags? : Bool
        @flags
      end

      def flags=(value : Bool)
        @flags = value
      end

      def add_option(option : CodeEnumOption, *options_list) : Array(CodeEnumOption)
        add_range(option, *options_list)
        [option].concat(options_list).each do |opt|
          @options_queue << opt unless @options_queue.includes?(opt)
        end
        [option].concat(options_list)
      end

      def options : Array(CodeEnumOption)
        @options_queue.select { |opt| get_child_elements(inner_only: true).includes?(opt) }
      end

      def enum_object : CodeConstant?
        @enum_object
      end

      def enum_object=(value : CodeConstant?)
        @enum_object = value
      end
    end
  end
end
