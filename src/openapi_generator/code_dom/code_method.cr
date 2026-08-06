module OpenApiGenerator
  module CodeDOM
    class CodeMethod < CodeTerminalWithKind(CodeMethodKind)
      include IDocumentedElement

      @return_type : CodeType?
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

      def return_type : CodeType?
        @return_type
      end

      def return_type=(value : CodeType?)
        ensure_elements_are_children(value) if value
        @return_type = value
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
        @parameters.values.sort! { |left, right| compare_parameters(left, right) }
      end

      def add_parameter(parameter : CodeParameter, *parameters_list) : Array(CodeParameter)
        all = [parameter].concat(parameters_list)
        all.each do |param|
          ensure_elements_are_children(param)
          @parameters[param.name] ||= param
        end
        all
      end

      def remove_parameters_by_kind(kind : CodeParameterKind, *kinds) : Nil
        @parameters.reject! { |_, parameter| parameter.of_kind?(kind, *kinds) }
      end

      def clear_parameters : Nil
        @parameters.clear
      end

      ERROR_CLIENT_RANGE         = "4XX"
      ERROR_SERVER_RANGE         = "5XX"
      ERROR_ALL_RANGE            = "XXX"
      PARAMETER_KIND_ORDER_HINTS = {
        CodeParameterKind::PathParameters         => 1,
        CodeParameterKind::RawUrl                 => 2,
        CodeParameterKind::RequestAdapter         => 3,
        CodeParameterKind::Path                   => 4,
        CodeParameterKind::RequestConfiguration   => 5,
        CodeParameterKind::RequestBody            => 6,
        CodeParameterKind::RequestBodyContentType => 7,
        CodeParameterKind::Serializer             => 8,
        CodeParameterKind::BackingStore           => 9,
        CodeParameterKind::SetterValue            => 10,
        CodeParameterKind::ParseNode              => 11,
        CodeParameterKind::Custom                 => 12,
        CodeParameterKind::SerializingDerivedType => 13,
      }

      def deduplicate_error_mappings : Nil
        client = @error_mappings[ERROR_CLIENT_RANGE]?
        server = @error_mappings[ERROR_SERVER_RANGE]?
        return unless client && server

        return unless client == server

        @error_mappings.delete(ERROR_SERVER_RANGE)
        @error_mappings.delete(ERROR_CLIENT_RANGE)
        @error_mappings[ERROR_ALL_RANGE] = client
      end

      private def compare_parameters(left : CodeParameter, right : CodeParameter) : Int32
        optional_comparison = (left.optional? ? 1 : 0) <=> (right.optional? ? 1 : 0)
        return optional_comparison unless optional_comparison == 0

        kind_comparison = parameter_kind_order_hint(left.kind) <=> parameter_kind_order_hint(right.kind)
        return kind_comparison unless kind_comparison == 0

        left.name.downcase <=> right.name.downcase
      end

      private def parameter_kind_order_hint(kind : CodeParameterKind) : Int32
        PARAMETER_KIND_ORDER_HINTS[kind]? || 14
      end
    end
  end
end
