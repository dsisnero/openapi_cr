module OpenApiGenerator
  module CodeDOM
    class PagingInformation
      property item_name : String = ""
      property next_link_name : String = ""
      property operation_name : String = ""

      def clone : PagingInformation
        result = PagingInformation.new
        result.item_name = item_name
        result.next_link_name = next_link_name
        result.operation_name = operation_name
        result
      end
    end

    class CodeMethod < CodeTerminalWithKind(CodeMethodKind)
      include IDocumentedElement
      include IDeprecableElement

      @return_type : CodeTypeBase?
      property accessed_property : CodeProperty?
      property base_url : String = ""
      property path_segment : String = ""
      property http_method : HttpMethod?
      property error_mappings : Hash(String, CodeTypeBase?) = {} of String => CodeTypeBase?
      property content_type : String = ""
      property response_content_type : String = ""
      property original_method : CodeMethod?
      property paging_information : PagingInformation?
      property deprecation : DeprecationInformation? = nil
      @documentation : CodeDocumentation
      @parameters : Hash(String, CodeParameter)
      @accepted_response_types : Array(String)

      def initialize(name : String = "", kind : CodeMethodKind = CodeMethodKind::Custom)
        super(name: name, kind: kind)
        @documentation = CodeDocumentation.new
        @async = false
        @static = false
        @abstract = false
        @parameters = {} of String => CodeParameter
        @accepted_response_types = [] of String
      end

      def documentation : CodeDocumentation
        @documentation
      end

      def accepted_response_types : Array(String)
        @accepted_response_types
      end

      def add_accepted_response_types(types : Enumerable(String)?) : Nil
        return unless types

        @accepted_response_types.concat(types)
      end

      def should_add_accept_header? : Bool
        !@accepted_response_types.empty?
      end

      def accept_header_value : String
        @accepted_response_types.join(", ")
      end

      def accessor? : Bool
        of_kind?(CodeMethodKind::Getter, CodeMethodKind::Setter)
      end

      def overload? : Bool
        !original_method.nil?
      end

      def return_type : CodeTypeBase?
        @return_type
      end

      def return_type=(value : CodeTypeBase?)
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

      def add_error_mapping(error_code : String?, type : CodeTypeBase?) : Nil
        raise ArgumentError.new("error_code cannot be nil or empty") if error_code.nil? || error_code.empty?
        raise ArgumentError.new("type cannot be nil") unless type
        return if has_error_mapping_code?(error_code)

        @error_mappings[error_code] = type
      end

      def has_error_mapping_code?(error_code : String?) : Bool
        raise ArgumentError.new("error_code cannot be nil or empty") if error_code.nil? || error_code.empty?

        !error_mapping_key(error_code).nil?
      end

      def replace_error_mapping(old_type : CodeTypeBase?, new_type : CodeTypeBase?) : Nil
        @error_mappings.each do |code, type|
          @error_mappings[code] = new_type if type == old_type
        end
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
        return if has_error_mapping_code?(ERROR_ALL_RANGE)

        client_key = error_mapping_key(ERROR_CLIENT_RANGE)
        server_key = error_mapping_key(ERROR_SERVER_RANGE)
        return unless client_key && server_key

        client = @error_mappings[client_key]?
        server = @error_mappings[server_key]?
        return unless client && server

        return unless equivalent_error_mapping_types?(client, server)

        @error_mappings.delete(server_key)
        @error_mappings.delete(client_key)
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

      private def error_mapping_key(error_code : String) : String?
        @error_mappings.keys.find { |key| key.compare(error_code, case_insensitive: true) == 0 }
      end

      private def equivalent_error_mapping_types?(left : CodeTypeBase, right : CodeTypeBase) : Bool
        return true if left == right

        return false unless left_type = left.as?(CodeType)
        return false unless right_type = right.as?(CodeType)

        left_definition = left_type.type_definition
        !left_definition.nil? && left_definition == right_type.type_definition
      end
    end
  end
end
