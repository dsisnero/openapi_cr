require "../spec_helper"

include OpenApiGenerator

private def executor_method(builder : KiotaBuilder, namespace_name : String, class_name : String) : CodeDOM::CodeMethod
  request_builder = builder.root_namespace.not_nil!
    .find_namespace_by_name(namespace_name).not_nil!
    .find_child_by_name(class_name, find_in_child_elements: false).as(CodeDOM::CodeClass)
  request_builder.methods.find! { |method| method.kind == CodeDOM::CodeMethodKind::RequestExecutor }
end

describe "operation executor return types" do
  it "maps successful plain text, binary, and no-content responses" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Return types", "version": "1.0"},
      "paths": {
        "/plain": {"get": {"responses": {"200": {"description": "OK", "content": {
          "text/plain": {"schema": {"type": "string"}}
        }}}}},
        "/binary": {"get": {"responses": {"200": {"description": "OK", "content": {
          "application/octet-stream": {"schema": {"type": "string", "format": "binary"}}
        }}}}},
        "/binary-without-schema": {"get": {"responses": {"200": {"description": "OK", "content": {
          "application/octet-stream": {}
        }}}}},
        "/empty": {"get": {"responses": {"204": {"description": "No content"}}}}
      }
    }))

    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))

    plain = executor_method(builder, "Client.plain", "PlainRequestBuilder")
    plain.return_type.not_nil!.name.should eq("string")
    plain.response_content_type.should eq("text/plain")

    binary = executor_method(builder, "Client.binary", "BinaryRequestBuilder")
    binary.return_type.not_nil!.name.should eq("binary")
    binary.response_content_type.should eq("application/octet-stream")

    schema_less_binary = executor_method(builder, "Client.binaryWithoutSchema", "BinaryWithoutSchemaRequestBuilder")
    schema_less_binary.return_type.not_nil!.name.should eq("binary")
    schema_less_binary.response_content_type.should eq("application/octet-stream")

    empty = executor_method(builder, "Client.empty", "EmptyRequestBuilder")
    empty.return_type.not_nil!.name.should eq("Nil")
  end

  it "preserves primitive response formats until Crystal refinement" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Formats", "version": "1.0"},
      "paths": {
        "/timestamp": {"get": {"responses": {"200": {"description": "OK", "content": {
          "application/json": {"schema": {"type": "string", "format": "date-time"}}
        }}}}},
        "/identifier": {"get": {"responses": {"200": {"description": "OK", "content": {
          "application/json": {"schema": {"type": "string", "format": "uuid"}}
        }}}}}
      }
    }))

    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))

    executor_method(builder, "Client.timestamp", "TimestampRequestBuilder").return_type.not_nil!.name.should eq("DateTimeOffset")
    executor_method(builder, "Client.identifier", "IdentifierRequestBuilder").return_type.not_nil!.name.should eq("Guid")

    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    executor_method(builder, "Client.timestamp", "TimestampRequestBuilder").return_type.not_nil!.name.should eq("Time")
    executor_method(builder, "Client.identifier", "IdentifierRequestBuilder").return_type.not_nil!.name.should eq("UUID")
  end

  it "creates a named model for an inline object response" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Inline", "version": "1.0"},
      "paths": {"/report": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"type": "object", "properties": {"count": {"type": "integer"}}}}
      }}}}}}
    }))

    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))

    response_type = executor_method(builder, "Client.report", "ReportRequestBuilder").return_type.as(CodeDOM::CodeType)
    response_type.name.should eq("ReportGetResponse")
    response_type.type_definition.should be_a(CodeDOM::CodeClass)
    response = response_type.type_definition.as(CodeDOM::CodeClass)
    response.properties.map(&.name).should eq(["count"])
  end

  it "creates a typed collection for inline object response items" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Inline collection", "version": "1.0"},
      "paths": {"/reports": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"type": "array", "items": {"type": "object", "properties": {"count": {"type": "integer"}}}}}
      }}}}}}
    }))

    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))

    response_type = executor_method(builder, "Client.reports", "ReportsRequestBuilder").return_type.as(CodeDOM::CodeType)
    response_type.collection_kind.should eq(CodeDOM::CodeTypeCollectionKind::Complex)
    response_type.generic_type_parameter_values.map(&.name).should eq(["ReportsGetResponse"])
    item_type = response_type.generic_type_parameter_values.first.as(CodeDOM::CodeType)
    item_type.type_definition.should be_a(CodeDOM::CodeClass)
  end

  it "creates a named enum for an inline response enum" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Inline enum", "version": "1.0"},
      "paths": {"/status": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"type": "string", "enum": ["open", "closed"]}}
      }}}}}}
    }))

    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))

    response_type = executor_method(builder, "Client.status", "StatusRequestBuilder").return_type.as(CodeDOM::CodeType)
    response_type.name.should eq("StatusGetResponse")
    response_type.type_definition.should be_a(CodeDOM::CodeEnum)
    response_type.type_definition.as(CodeDOM::CodeEnum).options.map(&.serialization_name).should eq(["open", "closed"])
  end

  it "keeps composed responses in the CodeDOM until Crystal refinement" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Composed", "version": "1.0"},
      "paths": {"/result": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"oneOf": [{"type": "string"}, {"type": "integer"}]}}
      }}}}}}
    }))

    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))

    response_type = executor_method(builder, "Client.result", "ResultRequestBuilder").return_type.as(CodeDOM::CodeUnionType)
    response_type.name.should eq("ResultGetResponseUnion")
    response_type.types.map(&.name).should eq(["integer", "string"])
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)
    wrapper = builder.models_namespace.not_nil!.find_child_by_name("ResultGetResponseUnion", find_in_child_elements: false).as(CodeDOM::CodeClass)
    wrapper.properties.map(&.name).should contain("string")
  end
end
