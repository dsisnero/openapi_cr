require "./spec_helper"

include OpenApiGenerator

describe "Real OpenAPI examples" do
  it "processes ModelWithDefaultValues.json end-to-end" do
    path = File.join(__DIR__, "..", "examples/ModelWithDefaultValues.json")
    File.exists?(path).should be_true

    doc = OpenAPI::OpenApiDocument.from_json_file(path)
    doc.should_not be_nil
    doc.openapi.should_not be_empty

    builder = KiotaBuilder.new("ApiClient", "models")
    tree = builder.create_uri_space(doc)
    tree.should_not be_nil

    root_ns = builder.create_source_model(tree)
    root_ns.should_not be_nil

    # Verify models were created
    if mn = builder.models_namespace
      children = mn.get_child_elements(inner_only: true)
      children.should_not be_empty
    end

    # Render to temp directory
    tmpdir = File.join(Dir.tempdir, "example_test_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)

    renderer = Codegen::CodeRenderer.new(tmpdir)
    if mn = builder.models_namespace
      paths = renderer.render_namespace(mn)
      paths.should_not be_empty

      # Verify at least one .cr file was created
      cr_files = paths.select(&.ends_with?(".cr"))
      cr_files.should_not be_empty

      # First file should contain valid Crystal
      content = File.read(cr_files.first)
      content.should contain("class ")
      content.should contain("include JSON::Serializable")
      content.should contain("end")
    end
  end

  it "processes SwaggerPetStore.json end-to-end" do
    path = File.join(__DIR__, "..", "examples/SwaggerPetStore.json")
    File.exists?(path).should be_true

    doc = OpenAPI::OpenApiDocument.from_json_file(path)
    doc.should_not be_nil

    paths_count = 0
    if paths = doc.paths
      paths_count = paths.size
    end
    paths_count.should be > 0

    builder = KiotaBuilder.new("PetStoreClient", "models")
    tree = builder.create_uri_space(doc)
    tree.should_not be_nil

    root_ns = builder.create_source_model(tree)
    root_ns.should_not be_nil

    # Verify namespaces were created from paths
    client_ns = root_ns.find_namespace_by_name("PetStoreClient")
    client_ns.should_not be_nil

    if mn = builder.models_namespace
      children = mn.get_child_elements(inner_only: true)
      children.should_not be_empty

      model = children.first
      if model.is_a?(CodeDOM::CodeClass)
        model.name.should_not be_empty
      end
    end
  end
end
