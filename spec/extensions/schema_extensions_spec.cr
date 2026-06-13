require "../spec_helper"

include OpenapiGenerator
E = OpenapiGenerator::Extensions::OpenApiSchemaExtensions

describe OpenapiGenerator::Extensions::OpenApiSchemaExtensions do
  describe "defensive" do
    it "handles null gracefully" do
      E.array?(nil).should be_false
      E.object?(nil).should be_false
      E.enum?(nil).should be_false
    end

    it "returns false for empty schema" do
      schema = OpenAPI::OpenApiSchema.from_json(%({}))
      E.array?(schema).should be_false
      E.object?(schema).should be_false
      E.enum?(schema).should be_false
    end
  end

  describe ".schema_name / .schema_names" do
    it "returns name from $ref" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"$ref": "microsoft.graph.entity"}))
      names = E.schema_names(schema)
      names.should contain("entity")
      E.schema_name(schema).should eq("entity")
      names.size.should eq(1)
    end

    it "returns empty for schema without ref" do
      schema = OpenAPI::OpenApiSchema.from_json(%({}))
      E.schema_names(schema).should be_empty
      E.schema_name(schema).should eq("")
    end

    it "returns names from allOf references" do
      json = %({
        "allOf": [
          {"$ref": "microsoft.graph.entity"},
          {"$ref": "microsoft.graph.user"}
        ]
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      names = E.schema_names(schema)
      names.should contain("entity")
      names.should contain("user")
      E.schema_name(schema).should eq("user")
    end

    it "returns names from anyOf references" do
      json = %({
        "anyOf": [
          {"$ref": "microsoft.graph.entity"},
          {"$ref": "microsoft.graph.user"}
        ]
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      names = E.schema_names(schema)
      names.should contain("entity")
      names.should contain("user")
    end

    it "returns names from oneOf references" do
      json = %({
        "oneOf": [
          {"$ref": "microsoft.graph.entity"},
          {"$ref": "microsoft.graph.user"}
        ]
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      names = E.schema_names(schema)
      names.should contain("entity")
      names.should contain("user")
    end

    it "returns name from items reference" do
      json = %({
        "type": "array",
        "items": {"$ref": "microsoft.graph.entity"}
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      names = E.schema_names(schema)
      names.should contain("entity")
      E.schema_name(schema).should eq("entity")
    end
  end

  describe ".array?" do
    it "returns false when items is empty" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "array"}))
      E.array?(schema).should be_false
    end

    it "returns false when items is empty" do
      json = %({"type": "array", "items": {}})
      schema = OpenAPI::OpenApiSchema.from_json(json)
      E.array?(schema).should be_false
    end

    it "returns true when items has a $ref" do
      json = %({"type": "array", "items": {"$ref": "microsoft.graph.entity"}})
      schema = OpenAPI::OpenApiSchema.from_json(json)
      E.array?(schema).should be_true
    end
  end

  describe ".referenced_schema?" do
    it "returns true for $ref schema" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"$ref": "microsoft.graph.entity"}))
      E.referenced_schema?(schema).should be_true
    end

    it "returns false for regular schema" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string"}))
      E.referenced_schema?(schema).should be_false
    end
  end

  describe ".class_name" do
    it "extracts class name from reference" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"$ref": "microsoft.graph.user"}))
      E.class_name(schema).should eq("user")
    end

    it "returns nil for anonymous schema" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "object"}))
      E.class_name(schema).should be_nil
    end
  end
end
