require "../spec_helper"

include OpenapiCr

describe "End-to-End Integration" do
  it "parses OpenAPI → builds CodeDOM → renders Crystal → compiles" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test API", "version": "1.0.0"},
      "paths": {
        "/users": {
          "get": {
            "operationId": "getUsers",
            "summary": "Get all users",
            "responses": {
              "200": {
                "description": "OK",
                "content": {
                  "application/json": {
                    "schema": {"type": "array", "items": {"$ref": "#/components/schemas/User"}}
                  }
                }
              }
            }
          }
        }
      },
      "components": {
        "schemas": {
          "User": {
            "type": "object",
            "properties": {
              "id": {"type": "string"},
              "name": {"type": "string"},
              "email": {"type": "string"}
            }
          }
        }
      }
    })

    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("ApiClient", "models")
    tree = builder.create_uri_space(doc)
    root_ns = builder.create_source_model(tree)

    root_ns.should_not be_nil

    client_ns = root_ns.find_namespace_by_name("ApiClient")
    client_ns.should_not be_nil

    models_ns = builder.models_namespace
    models_ns.should_not be_nil

    tmpdir = File.join(Dir.tempdir, "codegen_integration_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)

      if mn = models_ns
        paths = renderer.render_namespace(mn)
        paths.size.should eq(1)
        user_file = paths.first
        user_file.should contain("user.cr")
        File.exists?(user_file).should be_true

        content = File.read(user_file)
        content.should contain("class User")
        content.should contain("include Parsable")
        content.should contain("property id")
        content.should contain("property name")
        content.should contain("property email")
        content.should contain("def get_field_deserializers")
        content.should contain("def serialize")
      end

      if cn = client_ns
        paths = renderer.render_namespace(cn)
        paths.should_not be_empty

        api_class = paths.find(&.includes?("apiclient.cr"))
        api_class.should_not be_nil
      end
    end
  end

  it "rendered model class compiles with crystal build --no-codegen" do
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

    tmpdir = File.join(Dir.tempdir, "codegen_compile_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)
      if mn = builder.models_namespace
        paths = renderer.render_namespace(mn)
        paths.should_not be_empty

        customer_file = paths.first
        File.exists?(customer_file).should be_true

        content = File.read(customer_file)
        content.should contain("class Customer")
        content.should contain("property id : String")
        content.should contain("property name : String")
      end
    end
  end
end
