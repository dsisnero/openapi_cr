require "../spec_helper"
require "file_utils"

include OpenApiGenerator

describe "operation external documentation generation" do
  it "renders the external link and compiles the generated request builder" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Docs", "version": "1.0"},
      "paths": {"/users": {"get": {
        "description": "Lists users.",
        "externalDocs": {"description": "API reference", "url": "https://example.com/docs/users"},
        "responses": {"204": {"description": "No content"}}
      }}}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    tmpdir = File.join(Dir.tempdir, "external_docs_codegen_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)
    Dir.mkdir_p(File.join(tmpdir, "lib"))
    File.symlink(Dir.current, File.join(tmpdir, "lib", "openapi"))

    begin
      paths = Codegen::CodeRenderer.new(tmpdir, "Client").render_namespace(root)
      request_builder = paths.find!(&.ends_with?("users_request_builder.cr"))
      content = File.read(request_builder)
      content.should contain("# [API reference](https://example.com/docs/users)")

      error = IO::Memory.new
      result = Process.run(
        "crystal",
        ["build", request_builder],
        chdir: tmpdir,
        output: Process::Redirect::Close,
        error: error,
      )
      result.success?.should be_true, error.to_s
    ensure
      FileUtils.rm_rf(tmpdir)
    end
  end
end
