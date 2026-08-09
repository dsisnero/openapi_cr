require "../spec_helper"
require "file_utils"

include OpenApiGenerator

private def intersection_fixture : OpenAPI::OpenApiDocument
  OpenAPI::OpenApiDocument.from_json(%({
    "openapi": "3.0.1", "info": {"title": "Intersection", "version": "1.0"},
    "paths": {
      "/result": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"anyOf": [
          {"$ref": "#/components/schemas/Foo"}, {"$ref": "#/components/schemas/Bar"}
        ]}}
      }}}}},
      "/submit": {"post": {"requestBody": {"content": {"application/json": {"schema": {"anyOf": [
        {"$ref": "#/components/schemas/Foo"}, {"$ref": "#/components/schemas/Bar"}
      ]}}}}, "responses": {"204": {"description": "No content"}}}},
      "/envelope": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"$ref": "#/components/schemas/Envelope"}}
      }}}}}
    },
    "components": {"schemas": {
      "Foo": {"type": "object", "required": ["foo"], "properties": {"foo": {"type": "string"}}},
      "Bar": {"type": "object", "properties": {"bar": {"type": "integer"}}},
      "Envelope": {"type": "object", "properties": {"value": {"anyOf": [
        {"$ref": "#/components/schemas/Foo"}, {"$ref": "#/components/schemas/Bar"}
      ]}}}
    }}
  }))
end

private def intersection_builder : KiotaBuilder
  builder = KiotaBuilder.new("Client", "Models")
  document = intersection_fixture
  builder.create_source_model(builder.create_uri_space(document))
  # Envelope is a direct model-construction fixture. Component declarations are
  # otherwise materialized only when a generated operation reaches them.
  envelope = document.components.not_nil!.schemas.not_nil!["Envelope"]
  builder.create_model_class(builder.models_namespace.not_nil!, envelope, "Envelope")
  builder
end

describe "intersection type generation" do
  it "flattens anyOf object members for model properties" do
    builder = intersection_builder
    models = builder.models_namespace.not_nil!

    intersection = models.find_child_by_name("EnvelopeValueIntersection", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    intersection.properties.map(&.name).should eq(["bar", "foo"])
    envelope = models.find_child_by_name("Envelope", find_in_child_elements: false).as(CodeDOM::CodeClass)
    envelope.properties.find!(&.name.==("value")).type.not_nil!.name.should eq("EnvelopeValueIntersection")
  end

  it "uses flattened intersections in request bodies and responses" do
    builder = intersection_builder
    models = builder.models_namespace.not_nil!

    response = models.find_child_by_name("ResultGetResponseIntersection", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    response.properties.map(&.name).should eq(["bar", "foo"])

    request = models.find_child_by_name("SubmitRequestBodyIntersection", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    request.properties.map(&.name).should eq(["bar", "foo"])
  end

  it "renders, compiles, and serializes a flattened intersection" do
    builder = intersection_builder
    tmpdir = File.join(Dir.tempdir, "intersection_codegen_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)
    Dir.mkdir_p(File.join(tmpdir, "lib"))
    File.symlink(Dir.current, File.join(tmpdir, "lib", "openapi"))

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)
      renderer.render_namespace(builder.models_namespace.not_nil!)
      File.write(File.join(tmpdir, "main.cr"), <<-CRYSTAL)
        require "./models/envelope_value_intersection"

        value = EnvelopeValueIntersection.from_json(%({"foo":"hello","bar":2}))
        raise "foo was not deserialized" unless value.foo == "hello"
        raise "bar was not deserialized" unless value.bar == 2
        serializer = Serde::JsonSerializer.new
        value.serialize(serializer)
        raise "flattened fields were not serialized" unless String.new(serializer.to_bytes).includes?(%("foo":"hello"))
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
