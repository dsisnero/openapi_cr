require "../spec_helper"

include OpenApiGenerator

describe "Auto-require resolution" do
  it "resolves model refs correctly when similar names exist" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users/{id}/contacts": {
          "get": {
            "operationId": "listContacts",
            "responses": {
              "200": {
                "description": "OK",
                "content": {
                  "application/json": {
                    "schema": {
                      "$ref": "#/components/schemas/ContactCollectionResponse"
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
          "ContactCollectionResponse": {
            "type": "object",
            "properties": {"value": {"type": "array", "items": {"$ref": "#/components/schemas/Contact"}}}
          },
          "OrgContactCollectionResponse": {
            "type": "object",
            "properties": {"value": {"type": "array", "items": {"$ref": "#/components/schemas/OrgContact"}}}
          },
          "Contact": {"type": "object", "properties": {"id": {"type": "string"}}},
          "OrgContact": {"type": "object", "properties": {"id": {"type": "string"}}}
        }
      }
    })

    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("Client", "Models")
    tree = builder.create_uri_space(doc)
    builder.create_source_model(tree)
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    tmpdir = File.join(Dir.tempdir, "req_test_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir, "Client")
      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        contacts_file = paths.find { |p| p.includes?("contact_collection_response_request_builder") }
        contacts_file.should_not be_nil
        content = File.read(contacts_file.not_nil!)

        # Must require ContactCollectionResponse, not OrgContactCollectionResponse
        content.should contain("require \"./../../../models/contact_collection_response\"")
        content.should_not contain("org_contact_collection_response")
      end
    end
  end
end
