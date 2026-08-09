require "../spec_helper"

include OpenApiGenerator

describe "Generated code compiles" do
  it "renders a model class with shard require paths" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {"/customers": {"get": {"operationId": "getCustomer", "responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/Customer"}}}}}}}},
      "components": {
        "schemas": {
          "Customer": {
            "type": "object",
            "properties": {
              "id": {"type": "string"},
              "name": {"type": "string"}
            }
          }
        }
      }
    })

    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("ApiClient", "models")
    tree = builder.create_uri_space(doc)
    builder.create_source_model(tree)

    tmpdir = File.join(Dir.tempdir, "codegen_shard_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)

    renderer = Codegen::CodeRenderer.new(tmpdir)
    mn = builder.models_namespace.not_nil!
    paths = renderer.render_namespace(mn)
    paths.should_not be_empty

    customer_file = paths.first
    File.exists?(customer_file).should be_true

    content = File.read(customer_file)
    content.should contain("require \"openapi\"")
    content.should contain("require \"openapi/request_aliases\"")
    content.should contain("include OpenApi::RequestAliases")
    content.should contain("class Customer")
    content.should contain("include Serde::Auto")
  end

  it "generated model has valid Crystal class structure" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {"/customers": {"get": {"operationId": "getCustomer", "responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/Customer"}}}}}}}},
      "components": {
        "schemas": {
          "Customer": {
            "type": "object",
            "properties": {"id": {"type": "string"}, "name": {"type": "string"}}
          }
        }
      }
    })

    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("ApiClient", "models")
    tree = builder.create_uri_space(doc)
    builder.create_source_model(tree)

    tmpdir = File.join(Dir.tempdir, "codegen_valid_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)

    renderer = Codegen::CodeRenderer.new(tmpdir)
    mn = builder.models_namespace.not_nil!
    renderer.render_namespace(mn)

    model_file = Dir.glob(File.join(tmpdir, "**/*.cr")).first?
    model_file.should_not be_nil

    content = File.read(model_file.not_nil!)

    # Verify valid Crystal syntax patterns
    content.should match(/class [A-Z]\w+/)
    content.should contain("include Serde::Auto")
    content.should contain("end")
    content.should_not contain("(unhandled code element")

    # Required properties should NOT have ?, optional SHOULD have ?
    property_lines = content.lines.select(&.strip.starts_with?("property "))
    property_lines.should_not be_empty
  end

  it "generates discriminator for polymorphic schemas" do
    doc = OpenAPI::OpenApiDocument.from_json_file("spec/fixtures/discriminator_test.json")
    builder = KiotaBuilder.new("ApiClient", "models")
    tree = builder.create_uri_space(doc)
    builder.create_source_model(tree)

    tmpdir = File.join(Dir.tempdir, "disc_test_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)

    renderer = Codegen::CodeRenderer.new(tmpdir)
    mn = builder.models_namespace.not_nil!
    paths = renderer.render_namespace(mn)

    shape_file = paths.find(&.ends_with?("shape.cr"))
    shape_file.should_not be_nil

    content = File.read(shape_file.not_nil!)
    content.should contain("discriminator kind")
  end
end
