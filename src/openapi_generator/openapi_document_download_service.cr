module OpenapiGenerator
  class OpenApiDocumentDownloadService
    def load_from_file(path : String) : OpenAPI::OpenApiDocument
      ext = File.extname(path).downcase
      case ext
      when ".json"
        OpenAPI::OpenApiDocument.from_json_file(path)
      when ".yaml", ".yml"
        OpenAPI::OpenApiDocument.from_yaml_file(path)
      else
        raise "Unsupported file format: #{ext}. Expected .json, .yaml, or .yml"
      end
    end
  end
end
