require "../spec_helper"
require "file_utils"

include OpenApiGenerator

private def property_metadata_document : OpenAPI::OpenApiDocument
  OpenAPI::OpenApiDocument.from_json(%({
    "openapi": "3.0.1", "info": {"title": "Metadata", "version": "1.0"},
    "paths": {"/users": {"get": {"responses": {"200": {"description": "OK", "content": {
      "application/json": {"schema": {"$ref": "#/components/schemas/User"}}
    }}}}}},
    "components": {"schemas": {"User": {"type": "object", "required": ["expiresAt", "password"], "properties": {
      "expiresAt": {"type": "string", "nullable": true},
      "password": {"type": "string", "writeOnly": true}
    }}}}
  }))
end

private def property_metadata_builder : KiotaBuilder
  builder = KiotaBuilder.new("Client", "Models")
  builder.create_source_model(builder.create_uri_space(property_metadata_document))
  builder
end

describe "nullable and write-only model properties" do
  it "preserves OpenAPI metadata in the CodeDOM" do
    builder = property_metadata_builder
    user = builder.models_namespace.not_nil!
      .find_child_by_name("User", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)

    user.properties.find!(&.name.==("expiresAt")).type.not_nil!.nullable?.should be_true
    password = user.properties.find!(&.name.==("password"))
    password.type.not_nil!.nullable?.should be_false
    password.write_only?.should be_true
  end

  it "renders, compiles, and serializes the supported property directions" do
    builder = property_metadata_builder
    tmpdir = File.join(Dir.tempdir, "property_metadata_codegen_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)
    Dir.mkdir_p(File.join(tmpdir, "lib"))
    File.symlink(Dir.current, File.join(tmpdir, "lib", "openapi"))

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)
      renderer.render_namespace(builder.models_namespace.not_nil!)
      File.write(File.join(tmpdir, "main.cr"), <<-CRYSTAL)
        require "./models/user"

        user = User.from_json(%({"expiresAt":null,"password":"server-secret"}))
        raise "nullable value was not accepted" unless user.expiresAt.nil?
        raise "write-only value was deserialized" unless user.password == ""
        user.password = "client-secret"
        serializer = Serde::JsonSerializer.new
        user.serialize(serializer)
        output = String.new(serializer.to_bytes)
        raise "write-only value was not serialized" unless output.includes?(%("password":"client-secret"))
      CRYSTAL

      error = IO::Memory.new
      result = Process.run(
        "crystal",
        ["run", File.join(tmpdir, "main.cr")],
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
