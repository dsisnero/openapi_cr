require "../spec_helper"

include OpenApiGenerator

describe OpenApiDocumentDownloadService do
  describe "#load_from_file" do
    it "loads a JSON OpenAPI file" do
      path = File.tempname("openapi_test", ".json")
      File.write(path, %({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0.0"},
        "paths": {
          "/users": {
            "get": {
              "operationId": "getUsers",
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      }))
      begin
        service = OpenApiDocumentDownloadService.new
        doc = service.load_from_file(path)
        doc.openapi.should eq("3.0.0")
      ensure
        File.delete(path) if File.exists?(path)
      end
    end
  end
end

describe Extensions::OpenApiDocumentExtensions do
  describe ".api_root_url" do
    it "extracts root URL from server" do
      json = %({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0.0"},
        "servers": [{"url": "https://api.example.com/v1"}],
        "paths": {}
      })
      doc = OpenAPI::OpenApiDocument.from_json(json)
      result = Extensions::OpenApiDocumentExtensions.api_root_url(doc)
      result.should eq("https://api.example.com/v1")
    end

    it "strips trailing slash" do
      json = %({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0.0"},
        "servers": [{"url": "https://api.example.com/"}],
        "paths": {}
      })
      doc = OpenAPI::OpenApiDocument.from_json(json)
      result = Extensions::OpenApiDocumentExtensions.api_root_url(doc)
      result.should eq("https://api.example.com")
    end

    it "returns nil when no servers" do
      json = %({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0.0"},
        "paths": {}
      })
      doc = OpenAPI::OpenApiDocument.from_json(json)
      result = Extensions::OpenApiDocumentExtensions.api_root_url(doc)
      result.should be_nil
    end
  end
end
