require "../spec_helper"
require "../../src/openapi_generator/codegen/writers/class_writer"
require "../../src/openapi_generator/codegen/language_writer"

describe "BackedModel code generation" do
  it "generates include BackedModel when class has BackingStore property" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain("include BackedModel")
    output.should_not contain("include JSON::Serializable")
  end

  it "generates @backing_store property" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain("@backing_store : BackingStore = BackingStoreFactory.instance.call")
  end

  it "generates backing store-routed getter for String property" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain("def name : String?")
    output.should contain(%(@backing_store.get("name").try(&.as_s?)))
  end

  it "generates backing store-routed setter for String property" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain(%(@backing_store.set("name", value)))
  end

  it "generates backing store-routed getter for Int32 property" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain("def age : Int32?")
    output.should contain(%(@backing_store.get("age").try(&.as_i64?).try(&.to_i32)))
  end

  it "uses wire_name (serialization_name) when provided" do
    klass = OpenApiGenerator::CodeDOM::CodeClass.new("WireTest")
    klass.kind = OpenApiGenerator::CodeDOM::CodeClassKind::Model

    backing = OpenApiGenerator::CodeDOM::CodeProperty.new("backingStore")
    backing.kind = OpenApiGenerator::CodeDOM::CodePropertyKind::BackingStore
    klass.add_property(backing)

    prop = OpenApiGenerator::CodeDOM::CodeProperty.new("email")
    prop.kind = OpenApiGenerator::CodeDOM::CodePropertyKind::Custom
    prop.type = OpenApiGenerator::CodeDOM::CodeType.new("String")
    prop.serialization_name = "email_address"
    klass.add_property(prop)

    output = render_class(klass)

    output.should contain(%(@backing_store.get("email_address")))
    output.should contain(%(@backing_store.set("email_address", value)))
  end

  it "normal model (no backing store) uses JSON::Serializable" do
    klass = OpenApiGenerator::CodeDOM::CodeClass.new("PlainModel")
    klass.kind = OpenApiGenerator::CodeDOM::CodeClassKind::Model
    prop = OpenApiGenerator::CodeDOM::CodeProperty.new("title")
    prop.type = OpenApiGenerator::CodeDOM::CodeType.new("String")
    klass.add_property(prop)

    output = render_class(klass)

    output.should contain("include JSON::Serializable")
    output.should contain("property title : String?")
    output.should_not contain("BackedModel")
  end

  it "generates from_json for backed models" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain("def self.from_json(string : String) : self")
    output.should contain("instance.backing_store.initialization_completed = false")
    output.should contain("instance.backing_store.initialization_completed = true")
  end

  it "generates from_json with String property deserialization" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain(%(v = data["name"]?.try(&.as_s?)))
    output.should contain("instance.name = v")
  end

  it "generates from_json with Int32 property deserialization" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain(%(v = data["age"]?.try(&.as_i64?)))
    output.should contain("instance.age = v.to_i32")
  end

  it "generates to_json for backed models" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain("def to_json(json : JSON::Builder) : Nil")
    output.should contain("json.start_document")
    output.should contain("json.start_object")
    output.should contain("json.end_object")
    output.should contain("json.end_document")
    output.should contain("unless @backing_store.return_only_changed_values? || @backing_store.changed_values.has_key?")
  end

  it "generates to_json with return_only_changed guard" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain("unless @backing_store.return_only_changed_values?")
    output.should contain("@backing_store.changed_values.has_key?(\"name\")")
    output.should contain("@backing_store.changed_values.has_key?(\"age\")")
  end

  it "generates to_json with field entries for each property" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain(%(if v = name))
    output.should contain(%(json.field("name", v)))
    output.should contain(%(if v = age))
    output.should contain(%(json.field("age", v)))
  end

  it "generates to_json : String convenience method" do
    klass = build_backed_model_class
    output = render_class(klass)

    output.should contain("def to_json : String")
    output.should contain("IO::Memory.new")
    output.should contain("JSON::Builder.new(io)")
  end
end

describe "full pipeline: CrystalRefiner + ClassWriter" do
  it "refined model with backing store emits BackedModel output" do
    OpenApiGenerator::Refiners::CrystalRefiner.uses_backing_store = true

    root = OpenApiGenerator::CodeDOM::CodeNamespace.init_root_namespace
    ns = root.add_namespace("test")

    user_klass = OpenApiGenerator::CodeDOM::CodeClass.new("User")
    user_klass.kind = OpenApiGenerator::CodeDOM::CodeClassKind::Model
    name_prop = OpenApiGenerator::CodeDOM::CodeProperty.new("displayName")
    name_prop.type = OpenApiGenerator::CodeDOM::CodeType.new("String")
    user_klass.add_property(name_prop)
    age_prop = OpenApiGenerator::CodeDOM::CodeProperty.new("age")
    age_prop.type = OpenApiGenerator::CodeDOM::CodeType.new("Int32")
    user_klass.add_property(age_prop)
    ns.add_class(user_klass)

    OpenApiGenerator::Refiners::CrystalRefiner.refine(root)

    output = render_class(user_klass)

    output.should contain("include BackedModel")
    output.should contain("@backing_store : BackingStore = BackingStoreFactory.instance.call")
    output.should contain("def display_name : String?")
    output.should contain(%(@backing_store.get("displayName").try(&.as_s?)))
    output.should contain("def age : Int32?")
    output.should contain(%(@backing_store.get("age").try(&.as_i64?).try(&.to_i32)))
    output.should_not contain("include JSON::Serializable")
  ensure
    OpenApiGenerator::Refiners::CrystalRefiner.uses_backing_store = false
  end
end

private def render_class(klass : OpenApiGenerator::CodeDOM::CodeClass) : String
  io = IO::Memory.new
  writer = OpenApiGenerator::Codegen::LanguageWriter.new(io)
  OpenApiGenerator::Codegen::ClassWriter.new.write(writer, klass)
  io.to_s
end

private def build_backed_model_class : OpenApiGenerator::CodeDOM::CodeClass
  klass = OpenApiGenerator::CodeDOM::CodeClass.new("TestUser")
  klass.kind = OpenApiGenerator::CodeDOM::CodeClassKind::Model

  backing_store_prop = OpenApiGenerator::CodeDOM::CodeProperty.new("backingStore")
  backing_store_prop.kind = OpenApiGenerator::CodeDOM::CodePropertyKind::BackingStore
  klass.add_property(backing_store_prop)

  name_prop = OpenApiGenerator::CodeDOM::CodeProperty.new("name")
  name_prop.kind = OpenApiGenerator::CodeDOM::CodePropertyKind::Custom
  name_prop.type = OpenApiGenerator::CodeDOM::CodeType.new("String")
  klass.add_property(name_prop)

  age_prop = OpenApiGenerator::CodeDOM::CodeProperty.new("age")
  age_prop.kind = OpenApiGenerator::CodeDOM::CodePropertyKind::Custom
  age_prop.type = OpenApiGenerator::CodeDOM::CodeType.new("Int32")
  klass.add_property(age_prop)

  klass
end
