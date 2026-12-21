require "json"
require "yaml"

module OpenApiGenerator
  module OpenAPI
    class OpenApiDeprecationExtension
      include JSON::Serializable

      property description : String?
      property date : String?
      @[JSON::Field(key: "removalDate")]
      property removal_date : String?
      property version : String?
    end

    class OpenApiSchema
      include JSON::Serializable

      property title : String?
      @[JSON::Field(key: "type")]
      property type_raw : JSON::Any?
      property format : String?
      property description : String?
      property items : OpenApiSchema?
      property properties : Hash(String, OpenApiSchema)?
      @[JSON::Field(key: "additionalProperties")]
      property additional_properties_raw : JSON::Any?

      @[JSON::Field(key: "enum")]
      property enum_values : Array(JSON::Any)?
      @[JSON::Field(key: "allOf")]
      property all_of : Array(OpenApiSchema)?
      @[JSON::Field(key: "oneOf")]
      property one_of : Array(OpenApiSchema)?
      @[JSON::Field(key: "anyOf")]
      property any_of : Array(OpenApiSchema)?
      property required : Array(String)?
      property deprecated : Bool?
      property nullable : Bool?
      @[JSON::Field(key: "readOnly")]
      property read_only : Bool?
      @[JSON::Field(key: "writeOnly")]
      property write_only : Bool?

      property discriminator : OpenApiDiscriminator?

      @[JSON::Field(key: "$ref")]
      property ref : String?

      property default : JSON::Any?

      @[JSON::Field(key: "x-ms-deprecation")]
      property deprecation_extension : OpenApiDeprecationExtension?

      def type : String?
        type_values.find { |value| value != "null" }
      end

      def type=(value : String?)
        @type_raw = value ? JSON::Any.new(value) : nil
      end

      def type_values : Array(String)
        case raw = @type_raw.try(&.raw)
        when String
          [raw]
        when Array
          raw.compact_map(&.as_s?)
        else
          [] of String
        end
      end

      def nullable? : Bool
        @nullable == true || type_values.includes?("null")
      end

      def array? : Bool
        t = type
        t == "array"
      end

      def object? : Bool
        (t = type) ? t == "object" : false
      end

      def reference? : Bool
        !ref.nil?
      end

      def enum? : Bool
        !enum_values.nil?
      end

      def composed? : Bool
        if arr = all_of
          !arr.empty?
        elsif arr = one_of
          !arr.empty?
        elsif arr = any_of
          !arr.empty?
        else
          false
        end
      end
    end

    class OpenApiParameter
      include JSON::Serializable

      property name : String = ""

      @[JSON::Field(key: "in")]
      property in_parameter : String?

      def in : String?
        in_parameter
      end

      def in=(value : String?)
        self.in_parameter = value
      end

      property description : String?
      property required : Bool?
      property deprecated : Bool?
      property schema : OpenApiSchema?
      property content : Hash(String, OpenApiMediaType)?

      @[JSON::Field(key: "x-ms-deprecation")]
      property deprecation_extension : OpenApiDeprecationExtension?

      @[JSON::Field(key: "$ref")]
      property ref : String?
    end

    class OpenApiEncoding
      include JSON::Serializable

      @[JSON::Field(key: "contentType")]
      property content_type : String?
      property style : String?
      property explode : Bool?
    end

    class OpenApiMediaType
      include JSON::Serializable

      property schema : OpenApiSchema?
      property encoding : Hash(String, OpenApiEncoding)?
    end

    class OpenApiRequestBody
      include JSON::Serializable

      property description : String?
      property content : Hash(String, OpenApiMediaType) = {} of String => OpenApiMediaType
      property required : Bool?
    end

    class OpenApiResponse
      include JSON::Serializable

      property description : String = ""
      property content : Hash(String, OpenApiMediaType)?
      property schema : OpenApiSchema?

      @[JSON::Field(key: "$ref")]
      property ref : String?
    end

    class OpenApiPagingExtension
      include JSON::Serializable

      @[JSON::Field(key: "itemName")]
      property item_name : String = ""

      @[JSON::Field(key: "nextLinkName")]
      property next_link_name : String = ""

      @[JSON::Field(key: "operationName")]
      property operation_name : String = ""
    end

    class OpenApiExternalDocumentation
      include JSON::Serializable

      property description : String?
      property url : String = ""
    end

    class OpenApiOperation
      include JSON::Serializable

      property operation_id : String?

      @[JSON::Field(key: "operationId")]
      property operation_id_expanded : String?

      property summary : String?
      property description : String?
      @[JSON::Field(key: "externalDocs")]
      property external_docs : OpenApiExternalDocumentation?
      property deprecated : Bool?
      property parameters : Array(OpenApiParameter)?
      property request_body : OpenApiRequestBody?

      @[JSON::Field(key: "requestBody")]
      property request_body_expanded : OpenApiRequestBody?

      property responses : Hash(String, OpenApiResponse)?

      @[JSON::Field(key: "x-ms-pageable")]
      property paging_extension : OpenApiPagingExtension?

      @[JSON::Field(key: "x-ms-deprecation")]
      property deprecation_extension : OpenApiDeprecationExtension?

      def operation_id : String?
        operation_id_expanded || @operation_id
      end

      def request_body_obj : OpenApiRequestBody?
        request_body_expanded || @request_body
      end
    end

    class OpenApiPathItem
      include JSON::Serializable

      @[JSON::Field(key: "$ref")]
      property ref : String?

      property summary : String?
      property description : String?
      property get : OpenApiOperation?
      property put : OpenApiOperation?
      property post : OpenApiOperation?
      property delete : OpenApiOperation?
      property options : OpenApiOperation?
      property head : OpenApiOperation?
      property patch : OpenApiOperation?
      property trace : OpenApiOperation?
      property parameters : Array(OpenApiParameter)?

      def operations : Hash(String, OpenApiOperation)
        ops = {} of String => OpenApiOperation
        if g = get
          ops["GET"] = g
        end
        if p = put
          ops["PUT"] = p
        end
        if p = post
          ops["POST"] = p
        end
        if d = delete
          ops["DELETE"] = d
        end
        if o = options
          ops["OPTIONS"] = o
        end
        if h = head
          ops["HEAD"] = h
        end
        if p = patch
          ops["PATCH"] = p
        end
        if t = trace
          ops["TRACE"] = t
        end
        ops
      end
    end

    class OpenApiComponents
      include JSON::Serializable

      property schemas : Hash(String, OpenApiSchema)?
      property responses : Hash(String, OpenApiResponse)?
      property parameters : Hash(String, OpenApiParameter)?
    end

    class OpenApiDocument
      include JSON::Serializable

      property openapi : String = ""
      property swagger : String?
      property host : String?      # Swagger 2.0
      property base_path : String? # Swagger 2.0

      @[JSON::Field(key: "basePath")]
      property base_path_raw : String?

      property info : OpenApiInfo?
      property servers : Array(OpenApiServer)?
      property paths : Hash(String, OpenApiPathItem)?
      property webhooks : Hash(String, OpenApiPathItem)?
      property components : OpenApiComponents?
      property definitions : Hash(String, OpenApiSchema)?
      property parameters : Hash(String, OpenApiParameter)?
      property tags : Array(OpenApiTag)?

      def base_path : String?
        base_path_raw || @base_path
      end

      def base_url : String?
        if svr = servers
          if first = svr.first?
            first.url
          end
        elsif h = host
          scheme = "https"
          bp = base_path ? "/#{(base_path || "").lstrip('/')}" : ""
          "#{scheme}://#{h}#{bp}"
        end
      end

      # Crystal's JSON model preserves a reusable parameter as its $ref. Kiota's
      # OpenAPI reader exposes the reference target to the builder, so normalize
      # component parameter references before the code-generation pipeline uses
      # operation and path-item parameters.
      def resolve_component_parameter_references! : Nil
        component_parameters = components.try(&.parameters) || {} of String => OpenApiParameter
        swagger_parameters = parameters || {} of String => OpenApiParameter
        return if component_parameters.empty? && swagger_parameters.empty?

        paths.try do |path_items|
          path_items.each_value do |path_item|
            path_item.parameters = resolve_parameter_references(path_item.parameters, component_parameters, swagger_parameters)
            path_item.operations.each_value do |operation|
              operation.parameters = resolve_parameter_references(operation.parameters, component_parameters, swagger_parameters)
            end
          end
        end
      end

      def self.from_json_file(path : String) : OpenApiDocument
        content = File.read(path)
        from_json(content)
      end

      private def resolve_parameter_references(
        parameters : Array(OpenApiParameter)?,
        component_parameters : Hash(String, OpenApiParameter),
        swagger_parameters : Hash(String, OpenApiParameter),
      ) : Array(OpenApiParameter)?
        parameters.try do |items|
          items.map do |parameter|
            ref = parameter.ref
            next parameter unless ref

            parameter_name = ref.rpartition('/').last
            target = if ref.starts_with?("#/components/parameters/")
                       component_parameters[parameter_name]?
                     elsif ref.starts_with?("#/parameters/")
                       swagger_parameters[parameter_name]?
                     end
            next parameter unless target

            resolved = OpenApiParameter.from_json(target.to_json)
            resolved.description = parameter.description || resolved.description
            resolved
          end
        end
      end

      def self.from_yaml_file(path : String) : OpenApiDocument
        content = File.read(path)
        parsed = YAML.parse(content)
        from_json(parsed.to_json)
      end
    end

    class OpenApiInfo
      include JSON::Serializable

      property title : String = ""
      property version : String = ""
      property description : String?
    end

    class OpenApiTag
      include JSON::Serializable

      property name : String = ""
      property description : String?
    end
  end
end
