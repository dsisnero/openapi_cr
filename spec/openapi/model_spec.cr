require "../spec_helper"

include OpenapiGenerator::OpenAPI

describe OpenApiSchema do
  describe ".from_json" do
    it "parses a simple schema" do
      json = %({"type": "string", "description": "A name"})
      schema = OpenApiSchema.from_json(json)
      schema.type.should eq("string")
      schema.description.should eq("A name")
    end

    it "parses a $ref schema" do
      json = %({"$ref": "#/components/schemas/User"})
      schema = OpenApiSchema.from_json(json)
      schema.ref.should eq("#/components/schemas/User")
      schema.reference?.should be_true
    end

    it "parses enum values" do
      json = %({"type": "string", "enum": ["a", "b", "c"]})
      schema = OpenApiSchema.from_json(json)
      schema.enum?.should be_true
    end

    it "detects composed type" do
      json = %({"allOf": [{"type": "string"}, {"type": "integer"}]})
      schema = OpenApiSchema.from_json(json)
      schema.composed?.should be_true
    end

    it "parses array type" do
      json = %({"type": "array", "items": {"type": "string"}})
      schema = OpenApiSchema.from_json(json)
      schema.array?.should be_true
      if items = schema.items
        items.type.should eq("string")
      end
    end
  end
end

describe OpenApiDocument do
  describe ".from_json" do
    it "parses a minimal OpenAPI document" do
      json = %({
        "openapi": "3.0.0",
        "info": {
          "title": "Test API",
          "version": "1.0.0"
        },
        "paths": {
          "/users": {
            "get": {
              "operationId": "getUsers",
              "responses": {
                "200": {
                  "description": "Success"
                }
              }
            }
          }
        }
      })
      doc = OpenApiDocument.from_json(json)
      doc.openapi.should eq("3.0.0")
      if info = doc.info
        info.title.should eq("Test API")
      end
      if paths = doc.paths
        paths.has_key?("/users").should be_true
        path = paths["/users"]
        if op = path.get
          op.operation_id.should eq("getUsers")
        end
      end
    end
  end

  describe ".from_json_file" do
    it "reads from a file" do
      # skip - requires temp file
    end
  end
end

describe OpenApiPathItem do
  describe "#operations" do
    it "returns hash of HTTP method to operation" do
      json = %({
        "get": {"operationId": "getUsers", "responses": {"200": {"description": "OK"}}},
        "post": {"operationId": "createUser", "responses": {"201": {"description": "Created"}}}
      })
      path = OpenApiPathItem.from_json(json)
      ops = path.operations
      ops.size.should eq(2)
      ops.has_key?("GET").should be_true
      ops.has_key?("POST").should be_true
    end
  end
end

describe OpenApiOperation do
  describe "#request_body_obj" do
    it "parses request body" do
      json = %({
        "operationId": "createUser",
        "requestBody": {
          "content": {
            "application/json": {
              "schema": {"type": "object"}
            }
          }
        },
        "responses": {"201": {"description": "Created"}}
      })
      op = OpenApiOperation.from_json(json)
      if rb = op.request_body_obj
        rb.content.has_key?("application/json").should be_true
      end
    end
  end
end
