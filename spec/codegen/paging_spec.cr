require "../spec_helper"

include OpenApiGenerator

describe "Paging generation" do
  it "emits paging loop when response model has odata_next_link" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users": {
          "get": {
            "operationId": "listUsers",
            "summary": "List users",
            "responses": {
              "200": {
                "description": "OK",
                "content": {
                  "application/json": {
                    "schema": {
                      "$ref": "#/components/schemas/UserCollectionResponse"
                    }
                  }
                }
              }
            }
          }
        }
      },
      "components": {
        "schemas": {
          "UserCollectionResponse": {
            "type": "object",
            "properties": {
              "value": {
                "type": "array",
                "items": {"$ref": "#/components/schemas/User"}
              },
              "odata_next_link": {"type": "string"}
            }
          },
          "User": {
            "type": "object",
            "properties": {
              "id": {"type": "string"},
              "name": {"type": "string"}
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

    tmpdir = File.join(Dir.tempdir, "paging_test_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)
      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        users_file = paths.find { |p| p.includes?("user_collection_response_request_builder") }
        users_file.should_not be_nil
        content = File.read(users_file.not_nil!)
        content.should contain("while response && response.odata_next_link")
      end
    end
  end
end
