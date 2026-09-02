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
        "errors": {"type": "array", "items": {"type": "object", "properties": {"code": {"type": "string"}}}},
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
    object_property = unrefined_git_ref.unordered_properties.find!(&.name.==("object"))
    object_property.type.as(CodeDOM::CodeType).name.should eq("GitRefObject")
    object_property.type.as(CodeDOM::CodeType).type_definition.should be_a(CodeDOM::CodeClass)
    errors_property = unrefined_git_ref.unordered_properties.find!(&.name.==("errors"))
    errors_property.type.as(CodeDOM::CodeType).generic_type_parameter_values.first.name.should eq("GitRefErrors")

    object_model = builder.models_namespace.not_nil!
      .find_child_by_name("GitRefObject", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    object_model.unordered_properties.map(&.name).should contain("sha")
    errors_model = builder.models_namespace.not_nil!
      .find_child_by_name("GitRefErrors", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    errors_model.unordered_properties.map(&.name).should contain("code")
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    git_ref = builder.models_namespace.not_nil!
      .find_child_by_name("GitRef", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    prop_names = git_ref.unordered_properties.map(&.name)

    prop_names.should contain("object")
    prop_names.should_not contain("JSON::Any")
  end
end
