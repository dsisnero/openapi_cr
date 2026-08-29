require "../spec_helper"

include OpenApiGenerator

describe "Union type generation" do
  it "keeps oneOf properties as CodeDOM unions until refinement" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {"/items": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"$ref": "#/components/schemas/Item"}}
      }}}}}},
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

    mn = builder.models_namespace.not_nil!
    item = mn.find_child_by_name("Item", find_in_child_elements: false).as(CodeDOM::CodeClass)
    union = item.properties.find!(&.name.==("value")).type.as?(CodeDOM::CodeUnionType)
    union.should_not be_nil
    union.not_nil!.types.map(&.name).should eq(["boolean", "integer", "string"])
    mn.find_child_by_name("ItemValueUnion", find_in_child_elements: false).should be_nil

    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)
    wrapper = mn.find_child_by_name("ItemValueUnion", find_in_child_elements: false).as(CodeDOM::CodeClass)
    wrapper.original_composed_type.should be_a(CodeDOM::CodeUnionType)
    wrapper.properties.map(&.name).should eq(["boolean", "integer", "string"])
  end

  it "resolves requires for union variant model references" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {"/containers": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"$ref": "#/components/schemas/Container"}}
      }}}}}},
      "components": {
        "schemas": {
          "Widget": {"type": "object", "properties": {"id": {"type": "string"}}},
          "Container": {
            "type": "object",
            "properties": {
              "name": {"type": "string"},
              "item": {
                "oneOf": [
                  {"$ref": "#/components/schemas/Widget"},
                  {"type": "string"}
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
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    tmpdir = File.join(Dir.tempdir, "union_req_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)
      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        union_file = paths.find { |p| p.includes?("container_item_union") }.not_nil!
        content = File.read(union_file)
        content.should contain("require \"./widget\"")
      end
    end
  end
end
