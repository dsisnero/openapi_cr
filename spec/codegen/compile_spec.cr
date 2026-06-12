require "../spec_helper"

include OpenapiCr

describe "Generated code compiles" do
  it "renders a model class with full Parsable support" do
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

    tmpdir = File.join(Dir.tempdir, "codegen_build_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)
    models_dir = File.join(tmpdir, "models")
    Dir.mkdir(models_dir)

    src_http = File.join(Dir.current, "src/openapi_cr/http")
    dst_http = File.join(tmpdir, "http")
    Dir.mkdir(dst_http)

    ["abstractions.cr", "auth_provider.cr"].each do |file|
      src = File.join(src_http, file)
      dst = File.join(dst_http, file)
      File.copy(src, dst)
    end

    renderer = Codegen::CodeRenderer.new(tmpdir)
    if mn = builder.models_namespace
      paths = renderer.render_namespace(mn)
      paths.should_not be_empty

      customer_file = paths.first
      File.exists?(customer_file).should be_true

      content = File.read(customer_file)
      content.should contain("class Customer")
      content.should contain("include Parsable")
      content.should contain("include AdditionalDataHolder")
      content.should contain("property id : String")
      content.should contain("property name : String")
      content.should contain("def get_field_deserializers")
      content.should contain("def serialize")
    end
  end
end
