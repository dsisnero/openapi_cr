require "../spec_helper"

include OpenapiGenerator
include OpenapiGenerator::Codegen

def write_to_string(element : CodeDOM::CodeElement) : String
  io = IO::Memory.new
  writer = LanguageWriter.new(io)
  renderer = CodeRenderer.new("/tmp")
  renderer.write_element(element, writer)
  io.to_s
end

def write_property(name : String, type_name : String, kind : CodeDOM::CodePropertyKind = CodeDOM::CodePropertyKind::Custom) : String
  prop = CodeDOM::CodeProperty.new(name: name, kind: kind)
  prop.type = CodeDOM::CodeType.new(name: type_name)
  write_to_string(prop)
end

describe PropertyWriter do
  it "writes a property with type annotation" do
    output = write_property("name", "String")
    output.should eq("property name : String\n")
  end

  it "writes a property with Int32 type" do
    output = write_property("age", "integer")
    output.should eq("property age : Int32\n")
  end

  it "writes a property with Bool type" do
    output = write_property("active", "boolean")
    output.should eq("property active : Bool\n")
  end

  it "writes a request builder property with getter" do
    output = write_property("users", "UsersRequestBuilder", CodeDOM::CodePropertyKind::RequestBuilder)
    output.should contain("getter users : UsersRequestBuilder")
  end
end

describe MethodWriter do
  it "writes a method with Channel return type" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    output = write_to_string(meth)
    output.should contain("def get(request_configuration")
    output.should contain("Channel(User)")
    output.should contain("@request_adapter.send(request_info, User)")
    output.should contain("end")
  end

  it "writes a method with parameters" do
    meth = CodeDOM::CodeMethod.new(name: "post", kind: CodeDOM::CodeMethodKind::RequestGenerator)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    param = CodeDOM::CodeParameter.new(name: "body")
    param.type = CodeDOM::CodeType.new(name: "CreateUserRequest")
    meth.add_parameter(param)
    output = write_to_string(meth)
    output.should contain("def post(body : CreateUserRequest, request_configuration")
    output.should contain("Channel(User)")
  end

  it "writes request_adapter.send call in method body" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    output = write_to_string(meth)
    output.should contain("@request_adapter.send(request_info, User)")
  end

  it "writes to_*_request_information private method" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    output = write_to_string(meth)
    output.should contain("private def to_get_request_information")
    output.should contain("RequestInfo.new(")
    output.should contain("http_method:")
    output.should contain("path_parameters: @path_parameters")
  end
end

describe ConstructorWriter do
  it "writes an initialize method with ivar capture" do
    klass = CodeDOM::CodeClass.new(name: "UsersRequestBuilder")
    output = write_to_string(klass)
    output.should contain("class UsersRequestBuilder")
    output.should contain("def initialize")
    output.should contain("end")
  end

  it "writes request adapter parameter" do
    klass = CodeDOM::CodeClass.new(name: "MyBuilder")
    output = write_to_string(klass)
    output.should contain("request_adapter : RequestAdapter")
  end
end
