require "../spec_helper"

include OpenapiCr

describe "Generated code compiles" do
  it "renders a model class with shard require paths" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {},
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
    if mn = builder.models_namespace
      paths = renderer.render_namespace(mn)
      paths.should_not be_empty

      customer_file = paths.first
      File.exists?(customer_file).should be_true

      content = File.read(customer_file)
      content.should contain("require \"openapi_cr/http/abstractions\"")
      content.should contain("require \"openapi_cr/http/auth_provider\"")
      content.should contain("class Customer")
      content.should contain("include JSON::Serializable")
    end
  end
end
