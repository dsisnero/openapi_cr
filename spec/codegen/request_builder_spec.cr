require "../spec_helper"

include OpenapiGenerator
include OpenapiGenerator::Codegen

def render_class(klass : CodeDOM::CodeClass) : String
  io = IO::Memory.new
  writer = LanguageWriter.new(io)
  renderer = CodeRenderer.new("/tmp")
  renderer.write_element(klass, writer)
  io.to_s
end

describe "Request Builder Class rendering" do
  it "renders a complete request builder with executor method and request info" do
    klass = CodeDOM::CodeClass.new(name: "UsersRequestBuilder")
    klass.kind = CodeDOM::CodeClassKind::RequestBuilder

    get_meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    get_meth.return_type = CodeDOM::CodeType.new(name: "User")
    get_meth.http_method = CodeDOM::HttpMethod::Get
    klass.add_method(get_meth)

    output = render_class(klass)

    output.should contain("def get(request_configuration")
    output.should contain("Channel(User)")
    output.should contain("@request_adapter.send(request_info, User)")
    output.should contain("private def to_get_request_information")
    output.should contain("http_method: \"GET\"")
    output.should contain("path_parameters: @path_parameters")
  end

  it "renders indexer for parameterized path" do
    klass = CodeDOM::CodeClass.new(name: "UsersRequestBuilder")
    klass.kind = CodeDOM::CodeClassKind::RequestBuilder

    indexer = CodeDOM::CodeIndexer.new(name: "item-indexer")
    param = CodeDOM::CodeParameter.new(name: "id")
    indexer.index_parameter = param
    indexer.return_type = CodeDOM::CodeType.new(name: "ItemRequestBuilder")
    klass.add_child_element(indexer)

    output = render_class(klass)

    output.should contain("def [](id : String)")
    output.should contain("ItemRequestBuilder.new(")
    output.should contain("@request_adapter")
  end

  it "renders a model class with JSON::Serializable" do
    klass = CodeDOM::CodeClass.new(name: "User")
    klass.kind = CodeDOM::CodeClassKind::Model

    id_prop = CodeDOM::CodeProperty.new(name: "id")
    id_prop.type = CodeDOM::CodeType.new(name: "string")
    klass.add_property(id_prop)

    name_prop = CodeDOM::CodeProperty.new(name: "name")
    name_prop.type = CodeDOM::CodeType.new(name: "string")
    klass.add_property(name_prop)

    output = render_class(klass)

    output.should contain("class User")
    output.should contain("include JSON::Serializable")
    output.should contain("property id : String?")
    output.should contain("property name : String?")
    output.should contain("end")
  end

  it "renders POST method with body parameter and request info" do
    klass = CodeDOM::CodeClass.new(name: "ItemRequestBuilder")
    klass.kind = CodeDOM::CodeClassKind::RequestBuilder

    post_meth = CodeDOM::CodeMethod.new(name: "post", kind: CodeDOM::CodeMethodKind::RequestGenerator)
    post_meth.return_type = CodeDOM::CodeType.new(name: "User")
    post_meth.http_method = CodeDOM::HttpMethod::Post
    body_param = CodeDOM::CodeParameter.new(name: "body")
    body_param.type = CodeDOM::CodeType.new(name: "User")
    post_meth.add_parameter(body_param)
    klass.add_method(post_meth)

    output = render_class(klass)

    output.should contain("def post(body : User, request_configuration")
    output.should contain("Channel(User)")
    output.should contain("@request_adapter.send(request_info, User)")
    output.should contain("private def to_post_request_information")
    output.should contain("http_method: \"POST\"")
  end
end
