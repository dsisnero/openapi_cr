require "../spec_helper"

include OpenapiCr
include OpenapiCr::Codegen

def render(element : CodeDOM::CodeElement) : String
  io = IO::Memory.new
  writer = LanguageWriter.new(io)
  renderer = CodeRenderer.new("/tmp")
  renderer.write_element(element, writer)
  io.to_s
end

describe "Class rendering" do
  it "renders a model class with includes and properties" do
    klass = CodeDOM::CodeClass.new(name: "User")
    klass.kind = CodeDOM::CodeClassKind::Model
    prop = CodeDOM::CodeProperty.new(name: "id")
    prop.type = CodeDOM::CodeType.new(name: "string")
    klass.add_property(prop)

    output = render(klass)
    output.should contain("class User")
    output.should contain("include Parsable")
    output.should contain("include AdditionalDataHolder")
    output.should contain("property id : String")
    output.should contain("def get_field_deserializers")
    output.should contain("def serialize")
    output.should contain("end")
  end

  it "renders a request builder class with constructor" do
    klass = CodeDOM::CodeClass.new(name: "UsersRequestBuilder")
    klass.kind = CodeDOM::CodeClassKind::RequestBuilder

    output = render(klass)
    output.should contain("class UsersRequestBuilder")
    output.should contain("def initialize")
    output.should contain("request_adapter : RequestAdapter")
    output.should contain("end")
  end

  it "renders empty class correctly" do
    klass = CodeDOM::CodeClass.new(name: "EmptyClass")
    output = render(klass)
    output.should contain("class EmptyClass")
    output.should contain("def initialize(@request_adapter : RequestAdapter)")
  end
end

describe "Enum rendering" do
  it "renders an enum with options" do
    enum_def = CodeDOM::CodeEnum.new(name: "Status")
    enum_def.add_option(
      CodeDOM::CodeEnumOption.new(name: "Active"),
      CodeDOM::CodeEnumOption.new(name: "Inactive"),
      CodeDOM::CodeEnumOption.new(name: "Suspended"),
    )
    output = render(enum_def)
    output.should contain("enum Status")
    output.should contain("  Active")
    output.should contain("  Inactive")
    output.should contain("  Suspended")
    output.should contain("end")
  end

  it "renders an empty enum" do
    enum_def = CodeDOM::CodeEnum.new(name: "Empty")
    output = render(enum_def)
    output.should contain("enum Empty")
    output.should contain("end")
  end
end
