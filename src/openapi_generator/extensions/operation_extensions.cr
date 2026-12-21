module OpenApiGenerator
  module Extensions
    module OpenApiOperationExtensions
      SUCCESS_CODES = {"200", "201", "202", "203", "206", "2XX", "2xx", "default"}

      def self.response_schema(operation : OpenAPI::OpenApiOperation, components : OpenAPI::OpenApiComponents? = nil, mime_types : Array(String) = ["application/json"]) : OpenAPI::OpenApiSchema?
        if responses = operation.responses
          responses.each do |code, response|
            next unless SUCCESS_CODES.includes?(code)

            resolved = resolve_response_ref(response, components)

            if content = resolved.content
              schema = valid_schema(content, mime_types)
              return schema if schema
            end

            if schema = resolved.schema
              return schema
            end
          end
        end
        nil
      end

      def self.resolve_response_ref(response : OpenAPI::OpenApiResponse, components : OpenAPI::OpenApiComponents?) : OpenAPI::OpenApiResponse
        if (ref = response.ref) && (comps = components) && (resps = comps.responses)
          ref_name = ref.split('/').last
          if resolved = resps[ref_name]?
            return resolved
          end
        end
        response
      end

      def self.request_schema(operation : OpenAPI::OpenApiOperation, mime_types : Array(String) | StructuredMimeTypes = ["application/json"]) : OpenAPI::OpenApiSchema?
        rb = operation.request_body_obj
        return nil unless rb
        return nil unless rb.content
        valid_schema(rb.content, mime_types)
      end

      def self.valid_schemas(content : Hash(String, OpenAPI::OpenApiMediaType), mime_types : Array(String) | StructuredMimeTypes) : Array(OpenAPI::OpenApiSchema)
        types = mime_types.is_a?(StructuredMimeTypes) ? mime_types : StructuredMimeTypes.new(mime_types)
        content.compact_map do |mime, media_type|
          next unless schema = media_type.schema
          valid_media_type?(mime, types) ? schema : nil
        end
      end

      def self.valid_schema(content : Hash(String, OpenAPI::OpenApiMediaType), mime_types : Array(String) | StructuredMimeTypes) : OpenAPI::OpenApiSchema?
        types = mime_types.is_a?(StructuredMimeTypes) ? mime_types : StructuredMimeTypes.new(mime_types)
        content.each do |mime, media_type|
          next unless schema = media_type.schema
          return schema if valid_media_type?(mime, types)
        end
        nil
      end

      def self.valid_media_type?(mime : String, mime_types : StructuredMimeTypes) : Bool
        clean_mime = mime.split(';', 2).first.strip
        normalized_mime = vendor_specific_mime_type(clean_mime)
        mime_types.contains?(clean_mime) || mime_types.contains?(normalized_mime)
      end

      def self.multipart_form_data_schema?(content : Hash(String, OpenAPI::OpenApiMediaType), mime_types : Array(String) | StructuredMimeTypes) : Bool
        types = mime_types.is_a?(StructuredMimeTypes) ? mime_types : StructuredMimeTypes.new(mime_types)
        first = valid_schemas(content, types).first?
        return false unless first
        multipart = valid_schemas(content, StructuredMimeTypes.new(["multipart/form-data"])).first?
        !multipart.nil? && multipart.same?(first)
      end

      def self.multipart_top_mime_type?(content : Hash(String, OpenAPI::OpenApiMediaType), mime_types : Array(String) | StructuredMimeTypes) : Bool
        types = mime_types.is_a?(StructuredMimeTypes) ? mime_types : StructuredMimeTypes.new(mime_types)
        return false if types.empty?
        return false unless content.has_key?("multipart/form-data")
        return true if content.size == 1
        other_structured = content.keys.any? do |key|
          key != "multipart/form-data" && types.contains?(key)
        end
        return true unless other_structured
        types.first_key == "multipart/form-data"
      end

      # Kiota treats vendor-specific JSON types (for example
      # application/problem+json and application/vnd.github+json) as their
      # base structured media type when matching configured MIME types.
      private def self.vendor_specific_mime_type(mime_type : String) : String
        mime_type.gsub(/[^\/+]+\+/i, "")
      end
    end
  end
end
