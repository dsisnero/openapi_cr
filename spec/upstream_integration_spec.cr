require "./spec_helper"
require "yaml"

include OpenApiGenerator

describe "Upstream Integration Tests" do
  describe "ToDoApi.yaml" do
    it "generates a complete client from ToDoApi" do
      path = File.join(__DIR__, "..", "examples/ToDoApi.yaml")
      File.exists?(path).should be_true

      yaml = File.read(path)
      doc = OpenAPI::OpenApiDocument.from_json(YAML.parse(yaml).to_json)

      doc.info.should_not be_nil
      if paths = doc.paths
        paths.size.should be > 0
      end

      builder = KiotaBuilder.new("TodoClient", "models")
      tree = builder.create_uri_space(doc)
      root_ns = builder.create_source_model(tree)
      root_ns.should_not be_nil

      client_ns = root_ns.find_namespace_by_name("TodoClient")
      client_ns.should_not be_nil

      # Render to temp dir
      tmpdir = File.join(Dir.tempdir, "todo_#{Random.rand(99999)}")
      Dir.mkdir(tmpdir)
      renderer = Codegen::CodeRenderer.new(tmpdir)
      paths = renderer.render_namespace(root_ns)
      paths.should_not be_empty

      cr_files = paths.select(&.ends_with?(".cr"))
      cr_files.size.should be > 0
    end
  end

  describe "ModelWithDefaultValues.json" do
    it "creates model classes with properties" do
      path = File.join(__DIR__, "..", "examples/ModelWithDefaultValues.json")
      doc = OpenAPI::OpenApiDocument.from_json_file(path)

      builder = KiotaBuilder.new("Client", "models")
      tree = builder.create_uri_space(doc)
      builder.create_source_model(tree)

      if mn = builder.models_namespace
        children = mn.get_child_elements(inner_only: true)
        children.should_not be_empty

        children.each do |child|
          if child.is_a?(CodeDOM::CodeClass)
            child.properties.size.should be > 0
          end
        end
      end
    end
  end

  describe "SwaggerPetStore.json" do
    it "creates models from Swagger 2.0 definitions" do
      path = File.join(__DIR__, "..", "examples/SwaggerPetStore.json")
      doc = OpenAPI::OpenApiDocument.from_json_file(path)

      doc.swagger.should_not be_nil

      builder = KiotaBuilder.new("PetStore", "models")
      tree = builder.create_uri_space(doc)
      root_ns = builder.create_source_model(tree)

      root_ns.should_not be_nil

      if mn = builder.models_namespace
        children = mn.get_child_elements(inner_only: true)
        children.should_not be_empty
      end
    end

    it "renders PetStore models to compilable Crystal" do
      path = File.join(__DIR__, "..", "examples/SwaggerPetStore.json")
      doc = OpenAPI::OpenApiDocument.from_json_file(path)

      builder = KiotaBuilder.new("PetStore", "models")
      tree = builder.create_uri_space(doc)
      builder.create_source_model(tree)

      tmpdir = File.join(Dir.tempdir, "petstore_#{Random.rand(99999)}")
      Dir.mkdir(tmpdir)
      renderer = Codegen::CodeRenderer.new(tmpdir)

      if mn = builder.models_namespace
        paths = renderer.render_namespace(mn)
        cr_files = paths.select(&.ends_with?(".cr"))
        cr_files.should_not be_empty

        content = File.read(cr_files.first)
        content.should contain("include JSON::Serializable")
      end
    end
  end
end
