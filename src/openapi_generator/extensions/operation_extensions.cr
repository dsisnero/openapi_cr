module OpenApiGenerator
  module Extensions
    module OpenApiOperationExtensions
      SUCCESS_CODES = {"200", "201", "202", "203", "206", "2XX", "2xx", "default"}

      def self.response_schema(operation : OpenAPI::OpenApiOperation, mime_types : Array(String) = ["application/json"]) : OpenAPI::OpenApiSchema?
        if responses = operation.responses
          responses.each do |code, response|
            next unless SUCCESS_CODES.includes?(code)

            if content = response.content
              schema = valid_schema(content, mime_types)
              return schema if schema
            end

            if schema = response.schema
              return schema
            end
          end
        end
        nil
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
          clean_mime = mime.split(';')[0].strip
          if mime_types.any? { |mime_type| clean_mime == mime_type || clean_mime.includes?(mime_type) }
            return media_type.schema
          end
        end
        nil
      end
    end
  end
end
