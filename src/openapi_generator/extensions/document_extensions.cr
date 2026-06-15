require "uri"

module OpenApiGenerator
  module Extensions
    module OpenApiDocumentExtensions
      def self.api_root_url(document : OpenAPI::OpenApiDocument,
                            openapi_file_path : String = "") : String?
        return nil unless servers = document.servers

        url = servers.first?
        return nil unless url
        return nil if url.url.empty?

        candidate_url = url.url

        if !candidate_url.starts_with?("http") && openapi_file_path.starts_with?("http")
          begin
            file_uri = URI.parse(openapi_file_path)
            resolved = file_uri.resolve("/#{candidate_url.lstrip('/')}")
            candidate_url = resolved.to_s
          rescue
          end
        end

        candidate_url.rstrip('/')
      end
    end
  end
end
