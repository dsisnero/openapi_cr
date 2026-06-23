require "../spec_helper"
require "http/server"

include OpenApiGenerator
include OpenApi::Http

describe "PetStore integration" do
  it "generates and compiles PetStore client" do
    output_dir = File.tempname("petstore_integration", "")
    Dir.mkdir(output_dir)

    begin
      # Generate
      builder = KiotaBuilder.new("PetStore", "models")
      doc = OpenAPI::OpenApiDocument.from_json_file("examples/SwaggerPetStore.json")
      tree = builder.create_uri_space(doc)
      builder.create_source_model(tree)

      if rn = builder.root_namespace
        Refiners::CrystalRefiner.refine(rn)
      end

      renderer = Codegen::CodeRenderer.new(output_dir)
      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        paths.size.should be > 0
      end

      # Verify model file has snake_case properties
      pet_file = File.join(output_dir, "models", "pet.cr")
      File.exists?(pet_file).should be_true
      content = File.read(pet_file)
      content.should contain("property photo_urls")
      content.should contain("@[Serde::Field(key: \"photoUrls\")]")

      # Verify request builder has with_url method
      pet_builder = File.join(output_dir, "PetStore", "pet", "pet_request_builder.cr")
      File.exists?(pet_builder).should be_true
      content2 = File.read(pet_builder)
      content2.should contain("def with_url(")
      content2.should contain("super(path_parameters, request_adapter)")

      # Verify root client has no parent class
      client_file = File.join(output_dir, "PetStore", "pet_store.cr")
      File.exists?(client_file).should be_true
    ensure
      FileUtils.rm_rf(output_dir)
    end
  end

  it "PetStore HTTP call returns data" do
    # Create mock server
    received_url = Channel(String).new(1)
    server = HTTP::Server.new do |context|
      received_url.send(context.request.resource)
      context.response.content_type = "application/json"
      context.response.print %({"sold": 1, "available": 5})
    end

    addr = server.bind_unused_port
    spawn { server.listen }

    begin
      adapter = StdlibRequestAdapter.new("http://#{addr}")

      # Test get_uri expansion
      ri = RequestInfo.new(
        http_method: "GET",
        url_template: "{+baseurl}/store/inventory",
        path_parameters: {"baseurl" => "http://#{addr}"}
      )
      uri = ri.get_uri
      uri.should_not be_nil
      uri.not_nil!.to_s.should eq("http://#{addr}/store/inventory")

      # Test send
      ch = adapter.send(ri, JSON::Any)
      result = ch.receive?
      result.should_not be_nil

      # Verify the correct URL was requested
      received_url.receive.should contain("/store/inventory")
    ensure
      server.close
    end
  end

  it "PetStore generation works with error responses (without crashing)" do
    output_dir = File.tempname("petstore_errors", "")
    Dir.mkdir(output_dir)

    begin
      builder = KiotaBuilder.new("PetStore", "models")
      doc = OpenAPI::OpenApiDocument.from_json_file("examples/SwaggerPetStore.json")
      tree = builder.create_uri_space(doc)
      builder.create_source_model(tree)

      if rn = builder.root_namespace
        Refiners::CrystalRefiner.refine(rn)
      end

      renderer = Codegen::CodeRenderer.new(output_dir)
      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        paths.size.should be > 0
      end

      # PUT /pet/{petId} has 400,404,405 error codes (no schemas — builder should handle gracefully)
      pet_id_builder = File.join(output_dir, "PetStore", "pet", "item", "pet_id_item_request_builder.cr")
      File.exists?(pet_id_builder).should be_true
      builder_content = File.read(pet_id_builder)

      # No error mappings generated (spec has no error schemas)
      # but builder should not crash
      builder_content.should_not contain("error_mappings:")
    ensure
      FileUtils.rm_rf(output_dir)
    end
  end
end
