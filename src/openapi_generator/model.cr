require "json"
require "yaml"

module OpenApiGenerator
  module OpenAPI
    class OpenApiSchema
      include JSON::Serializable

      property title : String?
      property type : String?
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
      property in : String?
      property description : String?
      property required : Bool?
      property deprecated : Bool?
      property schema : OpenApiSchema?
      property content : Hash(String, OpenApiMediaType)?

      @[JSON::Field(key: "$ref")]
      property ref : String?
    end

    class OpenApiMediaType
      include JSON::Serializable

      property schema : OpenApiSchema?
      property encoding : Hash(String, JSON::Any)?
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
      property components : OpenApiComponents?
      property definitions : Hash(String, OpenApiSchema)?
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

      def self.from_json_file(path : String) : OpenApiDocument
        content = File.read(path)
        from_json(content)
      end

      # For large descriptions, decode only the paths selected by the CLI and
      # the component schemas reachable from those paths. This avoids eagerly
      # deserializing an entire component graph before path filtering can prune
      # it.
      def self.from_json_file_for_paths(path : String, path_patterns : Array(String)) : OpenApiDocument
        return from_json_file(path) if path_patterns.empty?

        root = JSON.parse(File.read(path)).as_h
        filter_json_paths(root, path_patterns)
        prune_component_schemas(root)
        from_json(JSON::Any.new(root).to_json)
      end

      private def self.prune_component_schemas(root : Hash(String, JSON::Any)) : Nil
        components = root["components"]?.try(&.as_h)
        schemas = components.try(&.["schemas"]?).try(&.as_h)
        return unless components && schemas

        required = Set(String).new
        collect_schema_references(root["paths"]?, required)
        queue = required.to_a
        inspected = Set(String).new
        until queue.empty?
          name = queue.shift
          next if inspected.includes?(name)
          inspected << name
          schema = schemas[name]?
          next unless schema
          known_references = required.size
          collect_schema_references(schema, required)
          required.each { |reference| queue << reference unless inspected.includes?(reference) } if required.size > known_references
        end
        components["schemas"] = JSON::Any.new(schemas.select { |schema_key, _| required.includes?(schema_key) })
      end

      private def self.collect_schema_references(value : JSON::Any?, required : Set(String)) : Nil
        return unless value
        case raw = value.raw
        when Hash(String, JSON::Any)
          if reference = raw["$ref"]?.try(&.as_s?)
            prefix = "#/components/schemas/"
            required << reference[prefix.size..] if reference.starts_with?(prefix)
          end
          raw.each_value { |child| collect_schema_references(child, required) }
        when Array(JSON::Any)
          raw.each { |child| collect_schema_references(child, required) }
        end
      end

      # Keep the raw JSON prefilter equivalent to KiotaBuilder#filter_paths so
      # bounded generation selects the same operations before deserialization.
      private def self.filter_json_paths(root : Hash(String, JSON::Any), patterns : Array(String)) : Nil
        paths = root["paths"]?.try(&.as_h)
        return unless paths

        parsed_patterns = patterns.map do |pattern|
          parts = pattern.split('#', 2)
          operations = Set(String).new
          parts[1]?.try { |list| list.split(',').each { |operation| operations << operation.strip.upcase unless operation.strip.empty? } }
          {parts[0].gsub(/\{[\w\d-]+\}/, "{*}"), operations}
        end
        non_operation_patterns = parsed_patterns.select(&.[1].empty?)
        operation_patterns = parsed_patterns.reject(&.[1].empty?)
        selected_paths = {} of String => JSON::Any

        paths.each do |path, path_item|
          path_matches = ->(pattern : String) { File.match?(pattern.downcase, path.downcase) }
          includes_path = non_operation_patterns.any? { |pattern, _| path_matches.call(pattern) }
          includes_operation = operation_patterns.any? { |pattern, _| path_matches.call(pattern) }
          next if !non_operation_patterns.empty? && !includes_path && !includes_operation

          if raw_path_item = path_item.as_h?
            unless includes_path
              raw_path_item.keys.each do |operation|
                next unless http_operation?(operation)
                selected = operation_patterns.any? do |pattern, operations|
                  path_matches.call(pattern) && operations.includes?(operation.upcase)
                end
                raw_path_item.delete(operation) unless selected
              end
            end
            next if raw_path_item.keys.none? { |operation| http_operation?(operation) }
          end
          selected_paths[path] = path_item
        end
        root["paths"] = JSON::Any.new(selected_paths)
      end

      private def self.http_operation?(value : String) : Bool
        {"get", "put", "post", "delete", "options", "head", "patch", "trace"}.includes?(value.downcase)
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
