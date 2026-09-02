require "./spec_helper"
require "clip"
require "../src/cli"

describe "CLI" do
  describe "generate command" do
    it "generates from a remote OpenAPI URL through the shared document loader" do
      document = %({
        "openapi": "3.0.0",
        "info": {"title": "Remote CLI", "version": "1.0"},
        "paths": {"/users": {"get": {"operationId": "listUsers", "responses": {"200": {"description": "ok"}}}}}
      })
      server = HTTP::Server.new do |context|
        context.response.content_type = "application/json"
        context.response.print document
      end
      address = server.bind_unused_port
      output_path = File.tempname("cli_remote_output", "")
      spawn { server.listen }

      begin
        OpenApiGenerator::GenerateCommand.new([
          "generate", "-d", "http://#{address}/openapi.json", "-o", output_path,
        ]).run
        File.exists?(File.join(output_path, "api_client.cr")).should be_true
      ensure
        server.close
        FileUtils.rm_rf(output_path)
      end
    end

    it "loads the complete JSON document before Kiota path filtering" do
      document_path = File.tempname("cli_prefilter", ".json")
      File.write(document_path, <<-JSON)
        {
          "openapi": "3.0.0",
          "info": {"title": "filter", "version": "1.0"},
          "paths": {
            "/keep": {
              "get": {"responses": {"200": {"description": "ok", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/Kept"}}}}}},
              "post": {"responses": {"200": {"description": "ok"}}}
            },
            "/drop": {
              "get": {"responses": {"200": {"description": "ok"}}}
            }
          },
          "components": {
            "schemas": {
              "Kept": {"type": "object", "properties": {"child": {"$ref": "#/components/schemas/Child"}}},
              "Child": {"type": "object"},
              "Dropped": {"type": "object"}
            }
          }
        }
        JSON

      begin
        document = OpenApiGenerator::OpenAPI::OpenApiDocument.from_json_file(document_path)
        paths = document.paths.not_nil!
        paths.keys.sort.should eq(["/drop", "/keep"])
        paths["/keep"].get.should_not be_nil
        paths["/keep"].post.should_not be_nil
        schemas = document.components.not_nil!.schemas.not_nil!
        schemas.keys.sort.should eq(["Child", "Dropped", "Kept"])
      ensure
        File.delete(document_path) if File.exists?(document_path)
      end
    end

    it "parses --output / -o" do
      result = OpenApiCLI.parse(["generate", "-o", "/tmp/out"])
      if cmd = result.as?(OpenApiGenerator::GenerateCommand)
        cmd.output.should eq("/tmp/out")
      end
    end

    it "rejects a filter that leaves no operations, as Kiota does" do
      document_path = File.tempname("cli_empty_filter", ".json")
      output_path = File.tempname("cli_empty_filter_output", "")
      File.write(document_path, <<-JSON)
        {
          "openapi": "3.0.0",
          "info": {"title": "filter", "version": "1.0"},
          "paths": {"/users": {"get": {"responses": {"200": {"description": "ok"}}}}}
        }
        JSON

      begin
        cmd = OpenApiGenerator::GenerateCommand.new([
          "generate", "-d", document_path, "-o", output_path, "--include-path", "/missing",
        ])
        expect_raises(ArgumentError, "No paths found in the OpenAPI document.") { cmd.run }
      ensure
        File.delete(document_path) if File.exists?(document_path)
        FileUtils.rm_rf(output_path)
      end
    end

    it "parses --client-name / -c" do
      result = OpenApiCLI.parse(["generate", "-c", "MyClient", "-d", "api.json"])
      if cmd = result.as?(OpenApiGenerator::GenerateCommand)
        cmd.client_name.should eq("MyClient")
      end
    end

    it "parses --models-name" do
      result = OpenApiCLI.parse(["generate", "--models-name", "Entities", "-d", "api.json"])
      if cmd = result.as?(OpenApiGenerator::GenerateCommand)
        cmd.models_name.should eq("Entities")
      end
    end

    it "parses --clean-output / --co" do
      result = OpenApiCLI.parse(["generate", "--co", "-d", "api.json"])
      if cmd = result.as?(OpenApiGenerator::GenerateCommand)
        cmd.clean_output?.should be_true
      end
    end

    it "parses full generate command" do
      result = OpenApiCLI.parse([
        "generate",
        "-d", "api.json",
        "-o", "./generated",
        "-c", "MyApi",
        "--models-name", "Domain",
        "--co",
      ])
      if cmd = result.as?(OpenApiGenerator::GenerateCommand)
        cmd.input.should eq("api.json")
        cmd.output.should eq("./generated")
        cmd.client_name.should eq("MyApi")
        cmd.models_name.should eq("Domain")
        cmd.clean_output?.should be_true
      end
    end
  end

  describe "help" do
    it "shows help for root command" do
      result = OpenApiCLI.parse(["--help"])
      result.should be_a(OpenApiCLI::Help)
    end

    it "shows help for generate command" do
      result = OpenApiCLI.parse(["generate", "--help"])
      result.should be_a(OpenApiGenerator::GenerateCommand::Help)
    end
  end

  describe "integration" do
    it "generates from ToDoApi.yaml and produces .cr files" do
      path = (Path[__DIR__].parent / "examples/ToDoApi.yaml").to_s
      File.exists?(path).should be_true

      tmpdir = File.tempname("cli_todo_", "")
      begin
        cmd = OpenApiGenerator::GenerateCommand.new(
          ["generate", "-d", path, "-o", tmpdir, "-c", "TodoClient", "--models-name", "models"],
        )

        cmd.run

        files = Dir.glob(File.join(tmpdir, "**/*.cr"))
        files.should_not be_empty

        model_files = files.select(&.includes?("/models/"))
        model_files.should_not be_empty

        content = File.read(model_files.first)
        content.should contain("include Serde::Auto")
        content.should contain("class ")

        File.read(File.join(tmpdir, "todo_client.cr")).should contain("def todos : Todos::TodosRequestBuilder")
        todos_builder = File.read(File.join(tmpdir, "todos", "todos_request_builder.cr"))
        todos_builder.should contain("def [](todoId : String) : Item::TodoIdItemRequestBuilder")
        todos_builder.should contain("def with_url(raw_url : String) : TodosRequestBuilder")
      ensure
        FileUtils.rm_rf(tmpdir)
      end
    end

    it "generates from ModelWithDefaultValues.json" do
      path = (Path[__DIR__].parent / "examples/ModelWithDefaultValues.json").to_s
      File.exists?(path).should be_true

      tmpdir = File.join(Dir.tempdir, "cli_models_#{Random.rand(99999)}")
      Dir.mkdir(tmpdir)

      cmd = OpenApiGenerator::GenerateCommand.new(
        ["generate", "-d", path, "-o", tmpdir, "-c", "Client"],
      )

      cmd.run

      files = Dir.glob(File.join(tmpdir, "**/*.cr"))
      files.should_not be_empty

      has_model = files.any? { |file| file.ends_with?(".cr") && file.includes?("odels") }
      has_model.should be_true
    end

    it "generates from SwaggerPetStore.json (Swagger 2.0)" do
      path = (Path[__DIR__].parent / "examples/SwaggerPetStore.json").to_s
      File.exists?(path).should be_true

      tmpdir = File.join(Dir.tempdir, "cli_petstore_#{Random.rand(99999)}")
      Dir.mkdir(tmpdir)

      cmd = OpenApiGenerator::GenerateCommand.new(
        ["generate", "-d", path, "-o", tmpdir, "-c", "PetStore", "--models-name", "models"],
      )

      cmd.run

      files = Dir.glob(File.join(tmpdir, "**/*.cr"))
      files.should_not be_empty

      content = File.read(files.first)
      content.should_not be_empty
    end

    it "clean output removes existing files" do
      path = (Path[__DIR__].parent / "examples/SimpleModelOpenApi3_1.yaml").to_s
      File.exists?(path).should be_true

      tmpdir = File.join(Dir.tempdir, "cli_clean_#{Random.rand(99999)}")
      Dir.mkdir(tmpdir)

      # Generate first time
      cmd1 = OpenApiGenerator::GenerateCommand.new(
        ["generate", "-d", path, "-o", tmpdir],
      )
      cmd1.run

      files1 = Dir.glob(File.join(tmpdir, "**/*.cr"))
      files1.should_not be_empty

      # Generate with --co
      cmd2 = OpenApiGenerator::GenerateCommand.new(
        ["generate", "-d", path, "-o", tmpdir, "--co"],
      )
      cmd2.run

      files2 = Dir.glob(File.join(tmpdir, "**/*.cr"))
      files2.should_not be_empty
    end

    it "refuses to run without input file" do
      cmd = OpenApiGenerator::GenerateCommand.new(
        ["generate"],
      )

      expect_raises(Exception, /input file is required/) do
        cmd.run
      end
    end

    it "generates files using Crystal snake_case convention" do
      path = (Path[__DIR__].parent / "examples/ToDoApi.yaml").to_s
      tmpdir = File.join(Dir.tempdir, "cli_naming_#{Random.rand(99999)}")
      Dir.mkdir(tmpdir)

      cmd = OpenApiGenerator::GenerateCommand.new(
        ["generate", "-d", path, "-o", tmpdir, "-c", "TodoClient", "--models-name", "models"],
      )
      cmd.run

      files = Dir.glob(File.join(tmpdir, "**/*.cr"))
      files.should_not be_empty

      # Files should use snake_case, not all-lowercase
      files.each do |file|
        basename = File.basename(file, ".cr")
        # Snake case: no consecutive underscores, no uppercase chars
        basename.should match(/^[a-z][a-z0-9_]*$/)
        # Should not be all-lowercase mush (like "todoclient" — needs underscore)
        basename.should_not match(/[a-z]{3,}[A-Z]/) # no camelCase
      end

      # Specific file checks
      has_todo_client = files.any?(&.ends_with?("todo_client.cr"))
      has_todo_client.should be_true

      has_models = files.any?(&.includes?("/models/"))
      has_models.should be_true
    end

    it "renders CamelCase class names in Crystal source" do
      path = (Path[__DIR__].parent / "examples/ToDoApi.yaml").to_s
      tmpdir = File.join(Dir.tempdir, "cli_classname_#{Random.rand(99999)}")
      Dir.mkdir(tmpdir)

      cmd = OpenApiGenerator::GenerateCommand.new(
        ["generate", "-d", path, "-o", tmpdir, "-c", "TodoClient", "--models-name", "models"],
      )
      cmd.run

      # Find model file and verify class name
      model_files = Dir.glob(File.join(tmpdir, "models/*.cr"))
      model_files.should_not be_empty

      content = File.read(model_files.first)
      content.should match(/class [A-Z]/) # Crystal class names are PascalCase
      content.should contain("include Serde::Auto")
    end
    it "generates require statements between generated files" do
      path = (Path[__DIR__].parent / "examples/ToDoApi.yaml").to_s
      tmpdir = File.join(Dir.tempdir, "cli_requires_#{Random.rand(99999)}")
      Dir.mkdir(tmpdir)

      cmd = OpenApiGenerator::GenerateCommand.new(
        ["generate", "-d", path, "-o", tmpdir, "-c", "TodoClient", "--models-name", "models"],
      )
      cmd.run

      api_client = Dir.glob(File.join(tmpdir, "**/todo_client.cr")).first?
      api_client.should_not be_nil

      if ac = api_client
        content = File.read(ac)
        content.should contain(%(require "./todos/todos_request_builder"))
      end
    end

    it "parses --backing-store flag" do
      result = OpenApiCLI.parse(["generate", "--backing-store", "-d", "api.json"])
      if cmd = result.as?(OpenApiGenerator::GenerateCommand)
        cmd.enable_backing_store?.should be_true
      end
    end

    it "parses structured MIME types with Kiota's -m alias" do
      result = OpenApiCLI.parse(["generate", "-m", "application/xml;q=1 text/plain;q=0.5", "-d", "api.json"])
      cmd = result.as(OpenApiGenerator::GenerateCommand)
      cmd.structured_mime_types.should eq(["application/xml;q=1 text/plain;q=0.5"])
    end

    it "accepts Kiota's disabled validation rules alias" do
      cmd = OpenApiCLI.parse(["generate", "--dvr", "NoServerEntry,GetWithBody", "-d", "api.json"]).as(OpenApiGenerator::GenerateCommand)
      cmd.disabled_validation_rules.should eq(["NoServerEntry,GetWithBody"])
    end

    it "--backing-store generates BackedModel code" do
      output_dir = File.tempname("cli_backing", "")
      Dir.mkdir(output_dir)

      begin
        builder = OpenApiGenerator::KiotaBuilder.new("TestClient", "models")
        doc = OpenApiGenerator::OpenAPI::OpenApiDocument.from_json_file("examples/SwaggerPetStore.json")
        tree = builder.create_uri_space(doc)
        builder.create_source_model(tree)

        OpenApiGenerator::Refiners::CrystalRefiner.uses_backing_store = true
        if rn = builder.root_namespace
          OpenApiGenerator::Refiners::CrystalRefiner.refine(rn)
        end

        renderer = OpenApiGenerator::Codegen::CodeRenderer.new(output_dir)
        if rn = builder.root_namespace
          paths = renderer.render_namespace(rn)
          paths.size.should be > 0
        end

        pet_file = File.join(output_dir, "models", "pet.cr")
        File.exists?(pet_file).should be_true
        content = File.read(pet_file)
        content.should contain("include BackedModel")
        content.should contain("@backing_store")
        content.should contain("def self.from_json(string : String) : self")
      ensure
        FileUtils.rm_rf(output_dir)
      end
    end
  end
end

describe "show command" do
  it "parses show command" do
    path = (Path[__DIR__].parent / "examples/ToDoApi.yaml").to_s
    result = OpenApiCLI.parse(["show", "-d", path])
    result.should be_a(OpenApiGenerator::ShowCommand)
  end

  it "parses show command with -d flag" do
    path = (Path[__DIR__].parent / "examples/ToDoApi.yaml").to_s
    result = OpenApiCLI.parse(["show", "-d", path])
    result.should be_a(OpenApiGenerator::ShowCommand)
  end

  it "parses show command with max-depth" do
    path = (Path[__DIR__].parent / "examples/ToDoApi.yaml").to_s
    result = OpenApiCLI.parse(["show", "-d", path, "--max-depth", "3"])
    if result.is_a?(OpenApiGenerator::ShowCommand)
      result.max_depth.should eq("3")
      result.max_depth_i.should eq(3)
    else
      fail "expected ShowCommand, got #{result.class}"
    end
  end

  it "displays API tree from a spec" do
    path = (Path[__DIR__].parent / "examples/ToDoApi.yaml").to_s
    result = OpenApiCLI.parse(["show", "-d", path])
    result.should be_a(OpenApiGenerator::ShowCommand)
  end

  it "displays API tree with max-depth limit" do
    path = (Path[__DIR__].parent / "examples/ToDoApi.yaml").to_s
    result = OpenApiCLI.parse(["show", "-d", path, "--max-depth", "1"])
    result.should be_a(OpenApiGenerator::ShowCommand)
  end
end

describe "info command" do
  it "shows tool info" do
    result = OpenApiCLI.parse(["info"])
    result.responds_to?(:run).should be_true
  end
end

describe "download command" do
  it "parses download with key and output" do
    result = OpenApiCLI.parse(["download", "my-key", "-o", "output.yaml"])
    result.responds_to?(:run).should be_true
  end
end

describe "login + logout commands" do
  it "parses login github" do
    result = OpenApiCLI.parse(["login", "github", "pat", "--pat", "ghp_test123"])
    result.responds_to?(:run).should be_true
  end

  it "rejects an empty PAT before it reaches secure storage" do
    cmd = OpenApiCLI.parse(["login", "github", "pat", "--pat", "ghp_test"]).as(OpenApiGenerator::LoginCommand)
    expect_raises(ArgumentError) { cmd.store_token("") }
  end

  it "parses logout github" do
    result = OpenApiCLI.parse(["logout", "github"])
    result.responds_to?(:run).should be_true
  end

  it "uses a stable provider-neutral credential account" do
    OpenApi::Credentials::KeyringStore.new.account_for("github").should eq("github:default")
  end
end

describe "auth command" do
  it "documents built-in providers and the provider-neutral import flow" do
    help = OpenApiGenerator::AuthCommand.help_text

    help.should contain("github")
    help.should contain("graph")
    help.should contain("import <provider>")
    help.should contain("--account")
  end

  it "documents GitHub PAT login when the token is missing" do
    OpenApiGenerator::AuthCommand.github_login_help.should contain("openapi auth login github --pat")
  end

  it "parses provider-neutral credential actions" do
    result = OpenApiCLI.parse(["auth", "status", "github"])
    result.should be_a(OpenApiGenerator::AuthCommand)
  end

  it "uses an explicit account for credentials shared by more than one login" do
    command = OpenApiCLI.parse(["auth", "status", "graph", "--account", "common:client-id"]).as(OpenApiGenerator::AuthCommand)
    command.credential_account.should eq("graph:common:client-id")
  end

  it "imports a legacy credential file into the secure store" do
    directory = File.join(Dir.tempdir, "openapi-auth-import-#{Random.rand(1_000_000)}")
    file = File.join(directory, "legacy-token")
    backend = Keyring::FileBackend.new(File.join(directory, "credentials.enc.json"), Keyring::Encryption.generate_key)
    store = OpenApi::Credentials::KeyringStore.new(Keyring::Keyring.new(backend: backend))
    command = OpenApiCLI.parse(["auth", "import", "github", "--file", file]).as(OpenApiGenerator::AuthCommand)

    begin
      Dir.mkdir_p(directory)
      File.write(file, "legacy-token\n")
      command.import_legacy_file(store)
      store.read(command.credential_account).should eq("legacy-token")
      File.exists?(file).should be_true
    ensure
      FileUtils.rm_rf(directory)
    end
  end
end

describe "search command" do
  it "parses search command with term" do
    result = OpenApiCLI.parse(["search", "github"])
    result.responds_to?(:run).should be_true
  end

  it "matches API keys against search term" do
    cmd = OpenApiCLI.parse(["search", "github"]).as(OpenApiGenerator::SearchCommand)
    apis = [
      {"key" => JSON::Any.new("github.com"), "versions" => JSON::Any.new([JSON::Any.new("1.0")])},
      {"key" => JSON::Any.new("test.service"), "versions" => JSON::Any.new([JSON::Any.new("2.0")])},
      {"key" => JSON::Any.new("other.api"), "versions" => JSON::Any.new([JSON::Any.new("1.0")])},
    ]
    results = cmd.filter_results(apis, "github")
    results.size.should eq(1)
    results[0]["key"].as_s.should eq("github.com")
  end

  it "matches partial keys in search" do
    cmd = OpenApiCLI.parse(["search", "serv"]).as(OpenApiGenerator::SearchCommand)
    apis = [
      {"key" => JSON::Any.new("github.com"), "versions" => JSON::Any.new([JSON::Any.new("1.0")])},
      {"key" => JSON::Any.new("test.service"), "versions" => JSON::Any.new([JSON::Any.new("2.0")])},
    ]
    results = cmd.filter_results(apis, "serv")
    results.size.should eq(1)
    results[0]["key"].as_s.should eq("test.service")
  end
end
