require "../spec_helper"

include OpenApiGenerator

describe "Streaming generation" do
  it "generates send_stream for octet-stream responses" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/files/{id}/content": {
          "get": {
            "operationId": "getFileContent",
            "responses": {
              "200": {
                "description": "OK",
                "content": {
                  "application/octet-stream": {
                    "schema": {"type": "string", "format": "binary"}
                  }
                }
              }
            }
          }
        }
      }
    })

    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("Client", "Models")
    tree = builder.create_uri_space(doc)
    builder.create_source_model(tree)
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    tmpdir = File.join(Dir.tempdir, "stream_test_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)
      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        content_file = paths.find { |p| p.includes?("content_request_builder") }
        content_file.should_not be_nil
        content = File.read(content_file.not_nil!)
        content.should contain("send_stream")
        content.should contain("Channel(IO)")
      end
    end
  end
end
