require "../spec_helper"
require "file_utils"

include OpenApiGenerator

describe "Error mapping generation" do
  it "renders and compiles default client and server error fallbacks" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Errors", "version": "1.0"},
      "paths": {"/tasks": {"get": {"responses": {
        "200": {"description": "OK"},
        "401": {"$ref": "#/components/responses/ErrorResponse"},
        "default": {"$ref": "#/components/responses/ErrorResponse"}
      }}}},
      "components": {
        "responses": {"ErrorResponse": {"description": "Error", "content": {"application/problem+json": {"schema": {"$ref": "#/components/schemas/Error"}}}}},
        "schemas": {"Error": {"type": "object", "properties": {"message": {"type": "string"}}}}
      }
    }))
    builder = KiotaBuilder.new("Client", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    Refiners::CrystalRefiner.refine(root)

    tmpdir = File.join(Dir.tempdir, "error_mapping_codegen_#{Random.rand(99999)}")
    Dir.mkdir_p(File.join(tmpdir, "lib"))
    File.symlink(Dir.current, File.join(tmpdir, "lib", "openapi"))

    begin
      paths = Codegen::CodeRenderer.new(tmpdir, "Client").render_namespace(root)
      request_builder = paths.find!(&.ends_with?("tasks_request_builder.cr"))
      content = File.read(request_builder)
      content.should contain(%("401" => ->(body : String) { Models::Error.from_json(body).as(OpenApi::Http::ApiError) }))
      # CrystalRefiner, like Kiota's refiners, deduplicates equivalent 4XX and
      # 5XX defaults into the all-error XXX mapping before writer output.
      content.should contain(%("XXX" => ->(body : String) { Models::Error.from_json(body).as(OpenApi::Http::ApiError) }))

      error = IO::Memory.new
      result = Process.run("crystal", ["build", request_builder], chdir: tmpdir, output: Process::Redirect::Close, error: error)
      result.success?.should be_true, error.to_s
    ensure
      FileUtils.rm_rf(tmpdir)
    end
  end
end
