require "../spec_helper"

include OpenApiGenerator

REMOTE_OPENAPI_JSON = %({
  "openapi": "3.0.0",
  "info": {"title": "Remote Test", "version": "1.0.0"},
  "paths": {"/users": {"get": {"responses": {"200": {"description": "OK"}}}}}
})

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

  describe "#load" do
    it "loads a JSON OpenAPI document from an HTTP URL" do
      server = HTTP::Server.new do |context|
        context.response.content_type = "application/json"
        context.response.print REMOTE_OPENAPI_JSON
      end
      address = server.bind_unused_port
      spawn { server.listen }

      begin
        service = OpenApiDocumentDownloadService.new
        document = service.load("http://#{address}/openapi.json")
        document.info.not_nil!.title.should eq("Remote Test")
      ensure
        server.close
      end
    end

    it "reports the source URL and status when a remote document cannot be downloaded" do
      server = HTTP::Server.new do |context|
        context.response.status_code = 404
        context.response.print "not found"
      end
      address = server.bind_unused_port
      spawn { server.listen }
      url = "http://#{address}/missing.json"

      begin
        service = OpenApiDocumentDownloadService.new
        expect_raises(ArgumentError, "Could not download the file at #{url}, reason: HTTP 404") do
          service.load(url)
        end
      ensure
        server.close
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
