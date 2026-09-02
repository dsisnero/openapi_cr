require "../spec_helper"

include OpenApiGenerator

describe "OpenAPI 3.1 type arrays" do
  it "renders a null-inclusive primitive type as a nilable Crystal property" do
    document = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.1.0",
      "info": {"title": "Type arrays", "version": "1.0"},
      "paths": {"/profile": {"get": {"responses": {"200": {"description": "ok", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/Profile"}}}}}}}},
      "components": {
        "schemas": {
          "Profile": {
            "type": "object",
            "properties": {"displayName": {"type": ["string", "null"]}}
          }
        }
      }
    }))

    schema = document.components.not_nil!.schemas.not_nil!["Profile"].properties.not_nil!["displayName"]
    schema.type.should eq("string")
    schema.nullable?.should be_true

    builder = KiotaBuilder.new("TypeArrayClient", "Models")
    tree = builder.create_uri_space(document)
    builder.create_source_model(tree)
    profile = builder.models_namespace.not_nil!.find_child_by_name("Profile", find_in_child_elements: false).as(CodeDOM::CodeClass)
    profile.properties.find!(&.name.==("displayName")).type.not_nil!.nullable?.should be_true
  end

  it "propagates nullability from a referenced component schema" do
    document = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Nullable reference", "version": "1.0"},
      "paths": {"/profile": {"get": {"responses": {"200": {"description": "ok", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/Profile"}}}}}}}},
      "components": {"schemas": {
        "Profile": {"type": "object", "required": ["license"], "properties": {"license": {"$ref": "#/components/schemas/NullableLicense"}}},
        "NullableLicense": {"type": "object", "nullable": true, "properties": {"key": {"type": "string"}}}
      }}
    }))

    builder = KiotaBuilder.new("NullableReferenceClient", "Models")
    builder.create_source_model(builder.create_uri_space(document))
    profile = builder.models_namespace.not_nil!.find_child_by_name("Profile", find_in_child_elements: false).as(CodeDOM::CodeClass)

    profile.properties.find!(&.name.==("license")).type.not_nil!.nullable?.should be_true
  end
end
