require "../spec_helper"
require "http"

include OpenApiGenerator

describe "Multipart generation" do
  it "generates multipart body construction for multipart/form-data requests" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/upload": {
          "post": {
            "operationId": "upload",
            "requestBody": {
              "content": {
                "multipart/form-data": {
                  "schema": {
                    "type": "object",
                    "properties": {
                      "file": {"type": "string", "format": "binary"},
                      "name": {"type": "string"}
                    }
                  }
                }
              }
            },
            "responses": {"200": {"description": "OK"}}
          }
        }
      }
    })

    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("Client", "Models")
    tree = builder.create_uri_space(doc)
    builder.create_source_model(tree)
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    tmpdir = File.join(Dir.tempdir, "multipart_test_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)
      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        upload_file = paths.find { |p| p.includes?("upload_request_builder") }
        upload_file.should_not be_nil
        content = File.read(upload_file.not_nil!)
        content.should contain("HTTP::FormData::Builder")
      end
    end
  end
end
