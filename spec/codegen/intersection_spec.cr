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
  it "does not let an enum option hide a referenced model declaration" do
    document = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Declaration collision", "version": "1.0"},
      "paths": {"/container": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"$ref": "#/components/schemas/Container"}}
      }}}}}},
      "components": {"schemas": {
        "Status": {"type": "string", "enum": ["deleted"]},
        "Deleted": {"type": "object", "properties": {"state": {"type": "string"}}},
        "Container": {"type": "object", "properties": {"deleted": {"$ref": "#/components/schemas/Deleted"}}}
      }}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(document))

    deleted = builder.models_namespace.not_nil!.get_child_elements(inner_only: true)
      .find { |child| child.is_a?(CodeDOM::CodeClass) && child.name == "Deleted" }
    deleted.should be_a(CodeDOM::CodeClass)
  end

  it "unwraps a meaningful anyOf member paired with a bare nullable object" do
    document = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Nullable anyOf", "version": "1.0"},
      "paths": {"/container": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"$ref": "#/components/schemas/Container"}}
      }}}}}},
      "components": {"schemas": {
        "Foo": {"type": "object", "properties": {"id": {"type": "string"}}},
        "Container": {"type": "object", "properties": {"value": {"anyOf": [
          {"$ref": "#/components/schemas/Foo"}, {"type": "object", "nullable": true}
        ]}}}
      }}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(document))

    container = builder.models_namespace.not_nil!.find_child_by_name("Container", find_in_child_elements: false).as(CodeDOM::CodeClass)
    value_type = container.properties.find!(&.name.==("value")).type.as(CodeDOM::CodeType)
    value_type.name.should eq("Foo")
    value_type.nullable?.should be_true
    builder.models_namespace.not_nil!.find_child_by_name("ContainerValueIntersection", find_in_child_elements: false).should be_nil
  end

  it "keeps anyOf model properties as CodeDOM intersections until refinement" do
    builder = intersection_builder
    models = builder.models_namespace.not_nil!
    envelope = models.find_child_by_name("Envelope", find_in_child_elements: false).as(CodeDOM::CodeClass)

    intersection = envelope.properties.find!(&.name.==("value")).type.as?(CodeDOM::CodeIntersectionType)
    intersection.should_not be_nil
    intersection.not_nil!.types.map(&.name).should eq(["Bar", "Foo"])
    models.find_child_by_name("EnvelopeValueIntersection", find_in_child_elements: false).should be_nil
  end

  it "bounds deep composed model names without collisions" do
    builder = KiotaBuilder.new("Client", "Models")
    schema = OpenAPI::OpenApiSchema.from_json(%({
      "type": "object", "properties": {
        "first": {"anyOf": [{"type": "object", "properties": {"a": {"type": "string"}}}, {"type": "object", "properties": {"b": {"type": "string"}}}]},
        "second": {"anyOf": [{"type": "object", "properties": {"a": {"type": "string"}}}, {"type": "object", "properties": {"b": {"type": "string"}}}]}
      }
    }))
    long_name = "NestedIntersection" * 12
    document = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Composed names", "version": "1.0"}, "paths": {}
    }))
    builder.create_source_model(builder.create_uri_space(document))
    models = builder.models_namespace.not_nil!

    builder.create_model_class(models, schema, long_name)

    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)
    generated_names = models.classes.map(&.name).reject { |name| name == long_name }
    generated_names.size.should eq(6)
    generated_names.each { |name| name.size.should be <= KiotaBuilder::MAX_COMPOSED_CLASS_NAME_LENGTH }
    generated_names.uniq.size.should eq(6)
  end

  it "bounds recursive intersection properties at Kiota's model-property depth limit" do
    document = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Recursive intersection", "version": "1.0"},
      "paths": {"/loop": {"get": {"responses": {"200": {"description": "OK", "content": {
        "application/json": {"schema": {"$ref": "#/components/schemas/Loop"}}
      }}}}}},
      "components": {"schemas": {
        "Loop": {"type": "object", "properties": {"child": {"anyOf": [
          {"$ref": "#/components/schemas/Loop"}, {"$ref": "#/components/schemas/Leaf"}
        ]}}},
        "Leaf": {"type": "object", "properties": {"value": {"type": "string"}}}
      }}
    }))
    builder = KiotaBuilder.new("Client", "Models")

    builder.create_source_model(builder.create_uri_space(document))

    models = builder.models_namespace.not_nil!
    loop_class = models.find_child_by_name("Loop", find_in_child_elements: false).as(CodeDOM::CodeClass)
    loop_class.properties.find!(&.name.==("child")).type.should be_a(CodeDOM::CodeIntersectionType)
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)
    intersection = models.find_child_by_name("LoopChildIntersection", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    intersection.properties.map(&.name).should eq(["leaf", "loop"])
    models.find_child_by_name("LoopChildIntersectionChildIntersection", find_in_child_elements: false).should be_nil
  end

  it "materializes anyOf object members as refiner wrapper properties" do
    builder = intersection_builder
    models = builder.models_namespace.not_nil!
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    intersection = models.find_child_by_name("EnvelopeValueIntersection", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    intersection.properties.map(&.name).should eq(["bar", "foo"])
    intersection.original_composed_type.should be_a(CodeDOM::CodeIntersectionType)
    envelope = models.find_child_by_name("Envelope", find_in_child_elements: false).as(CodeDOM::CodeClass)
    envelope.properties.find!(&.name.==("value")).type.not_nil!.name.should eq("EnvelopeValueIntersection")
  end

  it "uses refiner wrappers in request bodies and responses" do
    builder = intersection_builder
    models = builder.models_namespace.not_nil!
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    response = models.find_child_by_name("ResultGetResponseIntersection", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    response.properties.map(&.name).should eq(["bar", "foo"])

    request = models.find_child_by_name("SubmitRequestBodyIntersection", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    request.properties.map(&.name).should eq(["bar", "foo"])
  end

  it "renders, compiles, and serializes an intersection wrapper" do
    builder = intersection_builder
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)
    tmpdir = File.join(Dir.tempdir, "intersection_codegen_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)
    Dir.mkdir_p(File.join(tmpdir, "lib"))
    File.symlink(Dir.current, File.join(tmpdir, "lib", "openapi"))

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)
      renderer.render_namespace(builder.models_namespace.not_nil!)
      File.write(File.join(tmpdir, "main.cr"), <<-CRYSTAL)
        require "./models/envelope_value_intersection"

        value = Models::EnvelopeValueIntersection.from_json(%({"Foo":{"foo":"hello"},"Bar":{"bar":2}}))
        raise "foo wrapper was not deserialized" unless value.foo
        raise "bar wrapper was not deserialized" unless value.bar
        serializer = Serde::JsonSerializer.new
        value.serialize(serializer)
        raise "wrapper fields were not serialized" unless String.new(serializer.to_bytes).includes?(%("Foo":{"foo":"hello"}))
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
