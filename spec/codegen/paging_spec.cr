require "../spec_helper"

include OpenApiGenerator

describe "Paging generation" do
  it "uses x-ms-pageable names for the generated paging loop" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/answers": {
          "get": {
            "x-ms-pageable": {"itemName": "answerItems", "nextLinkName": "nextLink"},
            "responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/AnswerCollectionResponse"}}}}}
          }
        }
      },
      "components": {"schemas": {
        "AnswerCollectionResponse": {"type": "object", "properties": {
          "answerItems": {"type": "array", "items": {"type": "string"}},
          "nextLink": {"type": "string"}
        }}
      }}
    })
    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    tmpdir = File.join(Dir.tempdir, "paging_extension_test_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)
    renderer = Codegen::CodeRenderer.new(tmpdir)
    paths = renderer.render_namespace(builder.root_namespace.not_nil!)
    answers_file = paths.find { |path| path.includes?("answers_request_builder") }.not_nil!
    content = File.read(answers_file)

    content.should contain("while (nlink = first_page.next_link) && !nlink.empty?")
    content.should contain("first_page.answer_items.try { |rv| next_page.answer_items.try { |nv| rv.concat(nv) } }")
  end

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
        users_file = paths.find { |p| p.includes?("users_request_builder") }
        users_file.should_not be_nil
        content = File.read(users_file.not_nil!)
        content.should contain("while (nlink = first_page.odata_next_link) && !nlink.empty?")
      end
    end
  end
end
