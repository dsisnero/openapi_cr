require "../spec_helper"

include OpenApiGenerator

describe "Union type generation" do
  it "generates discriminated union wrapper for oneOf schemas" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/items": {
          "get": {
            "operationId": "getItem",
            "responses": {
              "200": {
                "description": "OK",
                "content": {
                  "application/json": {
                    "schema": {
                      "$ref": "#/components/schemas/Item"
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
          "Item": {
            "type": "object",
            "properties": {
              "id": {"type": "string"},
              "value": {
                "oneOf": [
                  {"type": "string"},
                  {"type": "integer"},
                  {"type": "boolean"}
                ]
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

    if mn = builder.models_namespace
      union_class = mn.find_child_by_name("Item_value", find_in_child_elements: false)
      union_class.should_not be_nil

      if uc = union_class.as?(CodeDOM::CodeClass)
        # Should have __type discriminator + 3 variant properties
        props = uc.properties
        props.any? { |p| p.name == "__type" }.should be_true
        props.any? { |p| p.name == "string0" }.should be_true
        props.any? { |p| p.name == "integer1" }.should be_true
        props.any? { |p| p.name == "boolean2" }.should be_true
        props.size.should eq(4)
      end
    end

    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    tmpdir = File.join(Dir.tempdir, "union_test_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)
      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        content = File.read(paths.find { |p| p.includes?("item_value") }.not_nil!)
        content.should contain("class Item_value")
        content.should contain("property __type : String?")
        content.should contain("property string0 : String?")
      end
    end
  end
end
