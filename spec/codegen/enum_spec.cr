require "../spec_helper"

include OpenApiGenerator

describe "Enum generation" do
  it "generates Crystal enum from OpenAPI enum schema" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {"/colors": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"$ref": "#/components/schemas/Color"}}
      }}}}}},
      "components": {
        "schemas": {
          "Color": {
            "type": "string",
            "enum": ["red", "green", "blue", "2fa_disabled"],
            "x-ms-enum": {
              "name": "Color",
              "modelAsString": false,
              "values": [
                {"name": "red", "value": "red", "description": "Red color"},
                {"name": "green", "value": "green"},
                {"name": "blue", "value": "blue"}
              ]
            }
          }
        }
      }
    })

    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("Client", "Models")
    tree = builder.create_uri_space(doc)
    builder.create_source_model(tree)

    tmpdir = File.join(Dir.tempdir, "enum_test_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)
      if mn = builder.models_namespace
        paths = renderer.render_namespace(mn)
        paths.should_not be_empty

        content = File.read(paths.first)
        content.should contain("enum Color")
        content.should contain("Red")
        content.should contain("Green")
        content.should contain("Blue")
        content.should contain("TwofaDisabled")
        content.should_not contain("2faDisabled")
      end
    end
  end
end
