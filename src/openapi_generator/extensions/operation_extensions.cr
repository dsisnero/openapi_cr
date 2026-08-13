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

      def self.request_schema(operation : OpenAPI::OpenApiOperation, mime_types : Array(String) = ["application/json"]) : OpenAPI::OpenApiSchema?
        rb = operation.request_body_obj
        return nil unless rb
        return nil unless rb.content
        valid_schema(rb.content, mime_types)
      end

      def self.valid_schema(content : Hash(String, OpenAPI::OpenApiMediaType), mime_types : Array(String)) : OpenAPI::OpenApiSchema?
        content.each do |mime, media_type|
          next unless media_type.schema
          clean_mime = mime.split(';', 2).first.strip.downcase
          normalized_mime = vendor_specific_mime_type(clean_mime)
          if mime_types.any? do |mime_type|
               configured_mime = mime_type.split(';', 2).first.strip.downcase
               clean_mime == configured_mime || normalized_mime == configured_mime
             end
            return media_type.schema
          end
        end
        nil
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
