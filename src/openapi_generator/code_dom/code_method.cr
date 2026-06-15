module OpenApiGenerator
  module CodeDOM
    class CodeMethod < CodeTerminalWithKind(CodeMethodKind)
      include IDocumentedElement

      property return_type : CodeType?
      property accessed_property : CodeProperty?
      property base_url : String = ""
      property path_segment : String = ""
      property http_method : HttpMethod?
      property error_mappings : Hash(String, CodeType?) = {} of String => CodeType?
      property content_type : String = ""
      property response_content_type : String = ""
      @documentation : CodeDocumentation
      @parameters : Hash(String, CodeParameter)

      def initialize(name : String = "", kind : CodeMethodKind = CodeMethodKind::Custom)
        super(name: name, kind: kind)
        @documentation = CodeDocumentation.new
        @async = false
        @static = false
        @abstract = false
        @parameters = {} of String => CodeParameter
      end

      def documentation : CodeDocumentation
        @documentation
      end

      def async? : Bool
        @async
      end

      def async=(value : Bool)
        @async = value
      end

      def static? : Bool
        @static
      end

      def static=(value : Bool)
        @static = value
      end

      def abstract? : Bool
        @abstract
      end

      def abstract=(value : Bool)
        @abstract = value
      end

      def parameters : Array(CodeParameter)
        @parameters.values.sort_by!(&.name)
      end

      def add_parameter(parameter : CodeParameter, *parameters_list) : Array(CodeParameter)
        all = [parameter].concat(parameters_list)
        all.each do |param|
          ensure_elements_are_children(param)
          @parameters[param.name] = param
        end
        all
      end

      ERROR_CLIENT_RANGE = "4XX"
      ERROR_SERVER_RANGE = "5XX"
      ERROR_ALL_RANGE    = "XXX"

      def deduplicate_error_mappings : Nil
        client = @error_mappings[ERROR_CLIENT_RANGE]?
        server = @error_mappings[ERROR_SERVER_RANGE]?
        return unless client && server

        return unless client == server

        @error_mappings.delete(ERROR_SERVER_RANGE)
        @error_mappings.delete(ERROR_CLIENT_RANGE)
        @error_mappings[ERROR_ALL_RANGE] = client
      end
    end
  end
end
