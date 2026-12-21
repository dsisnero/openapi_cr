require "../spec_helper"

include OpenApiGenerator

describe OpenApiDocumentDownloadService do
  it "loads a schema referenced from a relative external document into root components" do
    directory = File.tempname("openapi_external_reference", "")
    Dir.mkdir(directory)
    root_path = File.join(directory, "openapi.yaml")
    models_path = File.join(directory, "models.yaml")
    File.write(models_path, <<-YAML)
      openapi: 3.0.0
      info: {title: Models, version: '1.0'}
      paths: {}
      components:
        schemas:
          User:
            type: object
            properties:
              id: {type: string}
    YAML
    File.write(root_path, <<-YAML)
      openapi: 3.0.0
      info: {title: Root, version: '1.0'}
      paths:
        /users:
          get:
            operationId: listUsers
            responses:
              '200':
                description: ok
                content:
                  application/json:
                    schema:
                      $ref: './models.yaml#/components/schemas/User'
    YAML

    begin
      document = OpenApiDocumentDownloadService.new.load(root_path)
      schemas = document.components.not_nil!.schemas.not_nil!
      schemas.has_key?("User").should be_true
      response_schema = document.paths.not_nil!["/users"].get.not_nil!.responses.not_nil!["200"].content.not_nil!["application/json"].schema.not_nil!
      response_schema.ref.should eq("#/components/schemas/User")

      builder = KiotaBuilder.new("ExternalClient", "Models")
      tree = builder.create_uri_space(document)
      builder.create_source_model(tree)
      Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)
      output = File.join(directory, "generated")
      Codegen::CodeRenderer.new(output, "ExternalClient").render_namespace(builder.root_namespace.not_nil!)
      File.exists?(File.join(output, "models", "user.cr")).should be_true
      File.read(File.join(output, "users", "users_request_builder.cr")).should contain("Channel(Models::User)")
    ensure
      FileUtils.rm_rf(directory)
    end
  end

  it "closes nested relative references and preserves cycles as local references" do
    directory = File.tempname("openapi_nested_references", "")
    Dir.mkdir(directory)
    root_path = File.join(directory, "openapi.yaml")
    File.write(File.join(directory, "user.yaml"), <<-YAML)
      openapi: 3.0.0
      info: {title: User, version: '1.0'}
      paths: {}
      components:
        schemas:
          User:
            type: object
            properties:
              group: {$ref: './group.yaml#/components/schemas/Group'}
    YAML
    File.write(File.join(directory, "group.yaml"), <<-YAML)
      openapi: 3.0.0
      info: {title: Group, version: '1.0'}
      paths: {}
      components:
        schemas:
          Group:
            type: object
            properties:
              owner: {$ref: './user.yaml#/components/schemas/User'}
    YAML
    File.write(root_path, <<-YAML)
      openapi: 3.0.0
      info: {title: Root, version: '1.0'}
      paths:
        /users:
          get:
            responses:
              '200':
                description: ok
                content:
                  application/json:
                    schema: {$ref: './user.yaml#/components/schemas/User'}
    YAML

    begin
      document = OpenApiDocumentDownloadService.new.load(root_path)
      schemas = document.components.not_nil!.schemas.not_nil!
      schemas.keys.sort.should eq(["Group", "User"])
      schemas["User"].properties.not_nil!["group"].ref.should eq("#/components/schemas/Group")
      schemas["Group"].properties.not_nil!["owner"].ref.should eq("#/components/schemas/User")
    ensure
      FileUtils.rm_rf(directory)
    end
  end

  it "identifies the referring document and reference when an external target is missing" do
    directory = File.tempname("openapi_missing_reference", "")
    Dir.mkdir(directory)
    root_path = File.join(directory, "openapi.yaml")
    File.write(root_path, <<-YAML)
      openapi: 3.0.0
      info: {title: Root, version: '1.0'}
      paths:
        /users:
          get:
            responses:
              '200':
                description: ok
                content:
                  application/json:
                    schema: {$ref: './missing.yaml#/components/schemas/User'}
    YAML

    begin
      expect_raises(ArgumentError, /Could not resolve external reference \.\/missing\.yaml#\/components\/schemas\/User from #{Regex.escape(root_path)}/) do
        OpenApiDocumentDownloadService.new.load(root_path)
      end
    ensure
      FileUtils.rm_rf(directory)
    end
  end

  it "loads Swagger 2 external definitions and parameters and ignores non-reference links" do
    directory = File.tempname("openapi_swagger_external_reference", "")
    Dir.mkdir(directory)
    root_path = File.join(directory, "resources.json")
    File.write(File.join(directory, "types.json"), <<-JSON)
      {
        "swagger": "2.0",
        "info": {"title": "Types", "version": "1.0"},
        "paths": {},
        "definitions": {
          "ErrorResponse": {
            "type": "object",
            "properties": {
              "additionalInfo": {
                "type": "array",
                "items": {"$ref": "#/definitions/ErrorAdditionalInfo"}
              }
            }
          },
          "ErrorAdditionalInfo": {
            "type": "object",
            "properties": {"info": {"type": "object"}}
          }
        },
        "parameters": {
          "ApiVersionParameter": {
            "name": "api-version",
            "in": "query",
            "required": true,
            "type": "string"
          }
        }
      }
    JSON
    File.write(root_path, <<-JSON)
      {
        "swagger": "2.0",
        "info": {"title": "Resources", "version": "2021-04-01"},
        "host": "management.azure.com",
        "schemes": ["https"],
        "paths": {
          "/subscriptions/{subscriptionId}/resourcegroups": {
            "get": {
              "operationId": "ResourceGroups_List",
              "parameters": [
                {"$ref": "./types.json#/parameters/ApiVersionParameter"},
                {"$ref": "#/parameters/SubscriptionIdParameter"}
              ],
              "responses": {
                "200": {
                  "description": "OK",
                  "schema": {"$ref": "./types.json#/definitions/ErrorResponse"}
                }
              },
              "x-ms-examples": {
                "list": {"$ref": "./examples/list.json"}
              }
            }
          }
        },
        "parameters": {
          "SubscriptionIdParameter": {
            "name": "subscriptionId",
            "in": "path",
            "required": true,
            "type": "string"
          }
        }
      }
    JSON

    begin
      document = OpenApiDocumentDownloadService.new.load(root_path)
      definitions = document.definitions.not_nil!
      definitions.has_key?("ErrorResponse").should be_true
      definitions.has_key?("ErrorAdditionalInfo").should be_true
      document.parameters.not_nil!.has_key?("SubscriptionIdParameter").should be_true

      operation = document.paths.not_nil!["/subscriptions/{subscriptionId}/resourcegroups"].get.not_nil!
      operation.responses.not_nil!["200"].schema.not_nil!.ref.should eq("#/definitions/ErrorResponse")

      document.resolve_component_parameter_references!
      operation.parameters.not_nil!.map(&.name).should eq(["api-version", "subscriptionId"])
    ensure
      FileUtils.rm_rf(directory)
    end
  end

  it "resolves a relative component reference from a remote document" do
    server = HTTP::Server.new do |context|
      context.response.content_type = "application/json"
      case context.request.path
      when "/openapi.json"
        context.response.print %({"openapi":"3.0.0","info":{"title":"Root","version":"1.0"},"paths":{"/users":{"get":{"responses":{"200":{"description":"ok","content":{"application/json":{"schema":{"$ref":"models.json#/components/schemas/User"}}}}}}}}})
      when "/models.json"
        context.response.print %({"openapi":"3.0.0","info":{"title":"Models","version":"1.0"},"paths":{},"components":{"schemas":{"User":{"type":"object","properties":{"id":{"type":"string"}}}}}})
      else
        context.response.status_code = 404
      end
    end
    address = server.bind_unused_port
    spawn { server.listen }

    begin
      document = OpenApiDocumentDownloadService.new.load("http://#{address}/openapi.json")
      document.components.not_nil!.schemas.not_nil!.has_key?("User").should be_true
    ensure
      server.close
    end
  end
end
