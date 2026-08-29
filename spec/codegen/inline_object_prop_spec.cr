require "../spec_helper"

include OpenApiGenerator

describe "inline object property naming" do
  it "keeps a model property named object when a bare object type exists elsewhere" do
    json = %({
      "openapi": "3.0.1", "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/ref": {"get": {"operationId": "getRef", "responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/git-ref"}}}}}}},
        "/blob": {"get": {"operationId": "getBlob", "responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"type": "object"}}}}}}}
      },
      "components": {"schemas": {"git-ref": {"type": "object", "properties": {
        "object": {"type": "object", "properties": {"sha": {"type": "string"}}},
        "ref": {"type": "string"}
      }}}}
    })

    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("Client", "Models")
    tree = builder.create_uri_space(doc)
    builder.create_source_model(tree)
    unrefined_git_ref = builder.models_namespace.not_nil!
      .find_child_by_name("GitRef", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    unrefined_git_ref.unordered_properties.map(&.name).should contain("object")
    unrefined_git_ref.unordered_properties.find!(&.name.==("object"))
      .type.as(CodeDOM::CodeType).type_definition.should be_nil
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    git_ref = builder.models_namespace.not_nil!
      .find_child_by_name("GitRef", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    prop_names = git_ref.unordered_properties.map(&.name)

    prop_names.should contain("object")
    prop_names.should_not contain("JSON::Any")
  end
end
