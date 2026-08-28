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
