require "../spec_helper"

include OpenApiGenerator

describe OpenApiGenerator::Extensions::OpenApiOperationExtensions do
  it "gets response schema from 200 response" do
    operation = OpenAPI::OpenApiOperation.from_json(%({
      "responses": {
        "200": {
          "description": "OK",
          "content": {
            "application/json": {
              "schema": {"type": "string"}
            }
          }
        }
      }
    }))
    result = OpenApiGenerator::Extensions::OpenApiOperationExtensions.response_schema(operation)
    if r = result
      r.type.should eq("string")
    else
      fail "expected schema"
    end
  end

  it "returns nil for non-success response" do
    operation = OpenAPI::OpenApiOperation.from_json(%({
      "responses": {
        "400": {
          "description": "Error",
          "content": {
            "application/json": {
              "schema": {"type": "object"}
            }
          }
        }
      }
    }))
    result = Extensions::OpenApiOperationExtensions.response_schema(operation)
    result.should be_nil
  end

  it "returns nil when no matching mime type" do
    operation = OpenAPI::OpenApiOperation.from_json(%({
      "responses": {
        "200": {
          "description": "OK",
          "content": {
            "text/plain": {
              "schema": {"type": "string"}
            }
          }
        }
      }
    }))
    result = Extensions::OpenApiOperationExtensions.response_schema(operation)
    result.should be_nil
  end

  it "matches vendor JSON media types against application/json" do
    operation = OpenAPI::OpenApiOperation.from_json(%({
      "responses": {
        "200": {
          "description": "OK",
          "content": {
            "application/vnd.github+json; charset=utf-8": {
              "schema": {"type": "string"}
            }
          }
        }
      }
    }))

    Extensions::OpenApiOperationExtensions.response_schema(operation).not_nil!.type.should eq("string")
  end

  it "gets request schema" do
    operation = OpenAPI::OpenApiOperation.from_json(%({
      "operationId": "create",
      "requestBody": {
        "content": {
          "application/json": {
            "schema": {"type": "object", "properties": {"name": {"type": "string"}}}
          }
        }
      },
      "responses": {"201": {"description": "Created"}}
    }))
    result = OpenApiGenerator::Extensions::OpenApiOperationExtensions.request_schema(operation)
    if r = result
      r.object?.should be_true
    else
      fail "expected schema"
    end
  end

  it "returns nil when no request body" do
    operation = OpenAPI::OpenApiOperation.from_json(%({
      "operationId": "list",
      "responses": {"200": {"description": "OK"}}
    }))
    result = Extensions::OpenApiOperationExtensions.request_schema(operation)
    result.should be_nil
  end

  it "returns nil for empty content" do
    result = Extensions::OpenApiOperationExtensions.valid_schema(
      {} of String => OpenAPI::OpenApiMediaType,
      ["application/json"]
    )
    result.should be_nil
  end
end
