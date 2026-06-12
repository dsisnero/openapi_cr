require "../spec_helper"

include OpenapiCr
include OpenapiCr::Extensions

describe OpenApiSchemaExtensions do
  describe ".schema_name" do
    it "returns name from $ref" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"$ref": "#/components/schemas/User"}))
      result = OpenApiSchemaExtensions.schema_name(schema)
      result.should eq("User")
    end

    it "returns name from items for array" do
      schema = OpenAPI::OpenApiSchema.from_json(%({
        "type": "array",
        "items": {"$ref": "#/components/schemas/User"}
      }))
      result = OpenApiSchemaExtensions.schema_name(schema)
      result.should eq("User")
    end

    it "returns empty for anonymous object" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "object", "properties": {"name": {"type": "string"}}}))
      result = OpenApiSchemaExtensions.schema_name(schema)
      result.should eq("")
    end

    it "returns name from allOf single entry" do
      schema = OpenAPI::OpenApiSchema.from_json(%({
        "allOf": [{"$ref": "#/components/schemas/User"}]
      }))
      result = OpenApiSchemaExtensions.schema_name(schema)
      result.should eq("User")
    end
  end

  describe ".array?" do
    it "returns true for array type with items" do
      schema = OpenAPI::OpenApiSchema.from_json(%({
        "type": "array",
        "items": {"type": "string"}
      }))
      OpenApiSchemaExtensions.array?(schema).should be_true
    end

    it "returns false for string type" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string"}))
      OpenApiSchemaExtensions.array?(schema).should be_false
    end

    it "returns false for nil" do
      OpenApiSchemaExtensions.array?(nil).should be_false
    end
  end

  describe ".object?" do
    it "returns true for object type" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "object"}))
      OpenApiSchemaExtensions.object?(schema).should be_true
    end

    it "returns false for string type" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string"}))
      OpenApiSchemaExtensions.object?(schema).should be_false
    end
  end

  describe ".enum?" do
    it "returns true when enum values exist" do
      schema = OpenAPI::OpenApiSchema.from_json(%({
        "type": "string",
        "enum": ["a", "b", "c"]
      }))
      OpenApiSchemaExtensions.enum?(schema).should be_true
    end

    it "returns false for regular schema" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string"}))
      OpenApiSchemaExtensions.enum?(schema).should be_false
    end
  end

  describe ".referenced_schema?" do
    it "returns true for $ref schema" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"$ref": "#/components/schemas/User"}))
      OpenApiSchemaExtensions.referenced_schema?(schema).should be_true
    end

    it "returns false for inline schema" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string"}))
      OpenApiSchemaExtensions.referenced_schema?(schema).should be_false
    end
  end

  describe ".type_for_schema" do
    it "returns string for string type" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string"}))
      OpenApiSchemaExtensions.type_for_schema(schema).should eq("string")
    end

    it "returns integer for int32 format" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string", "format": "int32"}))
      OpenApiSchemaExtensions.type_for_schema(schema).should eq("integer")
    end

    it "returns enum for enum schema" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string", "enum": ["a"]}))
      OpenApiSchemaExtensions.type_for_schema(schema).should eq("enum")
    end

    it "returns object for object type" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "object"}))
      OpenApiSchemaExtensions.type_for_schema(schema).should eq("object")
    end

    it "returns array for array type" do
      schema = OpenAPI::OpenApiSchema.from_json(%({
        "type": "array",
        "items": {"type": "string"}
      }))
      OpenApiSchemaExtensions.type_for_schema(schema).should eq("array")
    end
  end

  describe ".format_to_type" do
    it "maps int32 to integer" do
      OpenApiSchemaExtensions.format_to_type("int32").should eq("integer")
    end

    it "maps date-time to string" do
      OpenApiSchemaExtensions.format_to_type("date-time").should eq("string")
    end

    it "maps binary to binary" do
      OpenApiSchemaExtensions.format_to_type("binary").should eq("binary")
    end

    it "maps nil to string" do
      OpenApiSchemaExtensions.format_to_type(nil).should eq("string")
    end
  end
end
