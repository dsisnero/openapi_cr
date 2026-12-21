require "../spec_helper"

include OpenApiGenerator
E = OpenApiGenerator::Extensions::OpenApiSchemaExtensions

describe OpenApiGenerator::Extensions::OpenApiSchemaExtensions do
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

  describe ".inclusive_union?" do
    it "returns false for nil" do
      E.inclusive_union?(nil).should be_false
    end

    it "returns false for schema without anyOf" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string"}))
      E.inclusive_union?(schema).should be_false
    end

    it "returns true when anyOf has multiple meaningful entries" do
      json = %({
        "anyOf": [
          {"type": "string"},
          {"type": "number"},
          {"type": "boolean"}
        ]
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      E.inclusive_union?(schema).should be_true
    end

    it "returns false when anyOf has only one meaningful entry" do
      json = %({
        "anyOf": [
          {"type": "string"},
          {}
        ]
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      E.inclusive_union?(schema).should be_false
    end
  end

  describe ".exclusive_union?" do
    it "returns false for nil" do
      E.exclusive_union?(nil).should be_false
    end

    it "returns false for schema without oneOf" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string"}))
      E.exclusive_union?(schema).should be_false
    end

    it "returns true when oneOf has multiple meaningful entries" do
      json = %({
        "oneOf": [
          {"type": "string"},
          {"type": "number"},
          {"type": "boolean"}
        ]
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      E.exclusive_union?(schema).should be_true
    end
  end

  describe ".odata_primitive_type?" do
    it "returns false for nil" do
      E.odata_primitive_type?(nil).should be_false
    end

    it "returns false for non-union schema" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string"}))
      E.odata_primitive_type?(schema).should be_false
    end

    it "returns false for 2-member union" do
      json = %({
        "oneOf": [
          {"type": "string", "enum": ["a", "b"]},
          {"type": "number"}
        ]
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      E.odata_primitive_type?(schema).should be_false
    end

    it "detects OData primitive with oneOf pattern" do
      json = %({
        "oneOf": [
          {"type": "string", "enum": ["P1D", "PT1H"]},
          {"type": "integer"},
          {"type": "string"}
        ]
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      E.odata_primitive_type?(schema).should be_true
    end

    it "detects OData primitive with anyOf pattern" do
      json = %({
        "anyOf": [
          {"type": "string", "enum": ["P1D", "PT1H"]},
          {"type": "number"},
          {"type": "string"}
        ]
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      E.odata_primitive_type?(schema).should be_true
    end

    it "detects OData backward compatible pattern" do
      json = %({
        "oneOf": [
          {"type": "string"},
          {"enum": ["auto", "manual"]},
          {"type": "number"}
        ]
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      E.odata_primitive_type?(schema).should be_true
    end

    it "returns false for non-OData 3-member union" do
      json = %({
        "oneOf": [
          {"type": "string"},
          {"type": "string"},
          {"type": "string"}
        ]
      })
      schema = OpenAPI::OpenApiSchema.from_json(json)
      E.odata_primitive_type?(schema).should be_false
    end
  end

  describe ".get_primitive_type" do
    it "returns string for string type" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string"}))
      result = E.get_primitive_type(schema, nil)
      result.should_not be_nil
      result.try(&.name).should eq("string")
    end

    it "returns integer for integer type" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "integer"}))
      result = E.get_primitive_type(schema, nil)
      result.should_not be_nil
      result.try(&.name).should eq("integer")
    end

    it "returns boolean for boolean type" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "boolean"}))
      result = E.get_primitive_type(schema, nil)
      result.should_not be_nil
      result.try(&.name).should eq("boolean")
    end

    it "returns DateTimeOffset for date-time format" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string", "format": "date-time"}))
      result = E.get_primitive_type(schema, "date-time")
      result.should_not be_nil
      result.try(&.name).should eq("DateTimeOffset")
    end

    it "returns TimeSpan for duration format" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string", "format": "duration"}))
      result = E.get_primitive_type(schema, "duration")
      result.should_not be_nil
      result.try(&.name).should eq("TimeSpan")
    end

    it "returns DateOnly for date format" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string", "format": "date"}))
      result = E.get_primitive_type(schema, "date")
      result.should_not be_nil
      result.try(&.name).should eq("DateOnly")
    end

    it "returns base64 for byte format" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": "string", "format": "byte"}))
      result = E.get_primitive_type(schema, "byte")
      result.should_not be_nil
      result.try(&.name).should eq("base64")
    end

    it "maps numeric string scalar unions with numeric formats to the numeric type" do
      cases = {
        %({"type": ["string", "integer"], "format": "int32"})         => "integer",
        %({"type": ["integer", "string"], "format": "int64"})         => "int64",
        %({"type": ["string", "integer", "null"], "format": "int32"}) => "integer",
        %({"type": ["number", "string"], "format": "double"})         => "double",
        %({"type": ["string", "number"], "format": "float"})          => "float",
      }
      cases.each do |json, expected|
        schema = OpenAPI::OpenApiSchema.from_json(json)
        result = E.get_primitive_type(schema, schema.format)
        result.should_not be_nil
        result.try(&.name).should eq(expected)
      end
    end

    it "does not map incompatible string formats on numeric string unions" do
      schema = OpenAPI::OpenApiSchema.from_json(%({"type": ["string", "integer"], "format": "uuid"}))
      E.get_primitive_type(schema, schema.format).should be_nil
    end

    it "returns nil for nil schema" do
      E.get_primitive_type(nil, nil).should be_nil
    end
  end
end
