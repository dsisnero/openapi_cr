require "../spec_helper"

include OpenApiGenerator
include OpenApiGenerator::Codegen
include OpenApiGenerator::Refiners

describe "Namespace-aware CodeWriter" do
  it "wraps a class in modules from its namespace" do
    tmpdir = File.join(Dir.tempdir, "ns_test_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)
    renderer = CodeRenderer.new(tmpdir, "ApiClient")

    root_ns = CodeDOM::CodeNamespace.init_root_namespace
    client_ns = root_ns.add_namespace("ApiClient")
    sub_ns = client_ns.add_namespace("ApiClient.me")

    client_class = CodeDOM::CodeClass.new(name: "ApiClient")
    client_class.kind = CodeDOM::CodeClassKind::RequestBuilder
    client_ns.add_class(client_class)

    klass = CodeDOM::CodeClass.new(name: "UserRequestBuilder")
    klass.kind = CodeDOM::CodeClassKind::RequestBuilder
    sub_ns.add_class(klass)

    CrystalRefiner.refine(root_ns)

    path = renderer.render_to_file(klass, sub_ns)
    content = File.read(path)

    content.should contain("module Me")
    content.should contain("class UserRequestBuilder")
    content.should contain("end # class UserRequestBuilder")
    content.should contain("end # module Me")
  end

  it "wraps nested namespace paths as nested modules" do
    tmpdir = File.join(Dir.tempdir, "ns_test_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)
    renderer = CodeRenderer.new(tmpdir, "ApiClient")

    root_ns = CodeDOM::CodeNamespace.init_root_namespace
    client_ns = root_ns.add_namespace("ApiClient")

    client_class = CodeDOM::CodeClass.new(name: "ApiClient")
    client_class.kind = CodeDOM::CodeClassKind::RequestBuilder
    client_ns.add_class(client_class)

    deep_ns = client_ns.add_namespace("ApiClient.users.item.transitive_member_of")

    klass = CodeDOM::CodeClass.new(name: "UserRequestBuilder")
    klass.kind = CodeDOM::CodeClassKind::RequestBuilder
    deep_ns.add_class(klass)

    CrystalRefiner.refine(root_ns)

    path = renderer.render_to_file(klass, deep_ns)
    content = File.read(path)

    content.should contain("module Users")
    content.should contain("module Item")
    content.should contain("module TransitiveMemberOf")
    content.should contain("class UserRequestBuilder")
  end

  it "does not wrap root client namespace class" do
    tmpdir = File.join(Dir.tempdir, "ns_test_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)
    renderer = CodeRenderer.new(tmpdir, "ApiClient")

    root_ns = CodeDOM::CodeNamespace.init_root_namespace
    client_ns = root_ns.add_namespace("ApiClient")

    klass = CodeDOM::CodeClass.new(name: "ApiClient")
    klass.kind = CodeDOM::CodeClassKind::RequestBuilder
    client_ns.add_class(klass)

    CrystalRefiner.refine(root_ns)

    path = renderer.render_to_file(klass, client_ns)
    content = File.read(path)

    content.should contain("class ApiClient")
    content.should contain("class ApiClient\n  include OpenApi::RequestAliases")
    content.should_not contain("module ApiClient")
  end

  it "wraps model classes in Models module" do
    tmpdir = File.join(Dir.tempdir, "ns_test_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)
    renderer = CodeRenderer.new(tmpdir, "ApiClient")

    root_ns = CodeDOM::CodeNamespace.init_root_namespace
    client_ns = root_ns.add_namespace("ApiClient")

    client_class = CodeDOM::CodeClass.new(name: "ApiClient")
    client_class.kind = CodeDOM::CodeClassKind::RequestBuilder
    client_ns.add_class(client_class)

    models_ns = root_ns.add_namespace("Models")

    klass = CodeDOM::CodeClass.new(name: "User")
    klass.kind = CodeDOM::CodeClassKind::Model
    models_ns.add_class(klass)

    CrystalRefiner.refine(root_ns)

    path = renderer.render_to_file(klass, models_ns)
    content = File.read(path)

    content.should contain("module Models")
    content.should contain("class User")
    content.should contain("end # class User")
    content.should contain("end # module Models")
  end

  it "writes namespace-qualified type in request builder property" do
    tmpdir = File.join(Dir.tempdir, "ns_test_#{Random.rand(99999)}")
    Dir.mkdir(tmpdir)
    renderer = CodeRenderer.new(tmpdir, "ApiClient")

    root_ns = CodeDOM::CodeNamespace.init_root_namespace
    client_ns = root_ns.add_namespace("ApiClient")
    me_ns = client_ns.add_namespace("ApiClient.me")

    client_class = CodeDOM::CodeClass.new(name: "ApiClient")
    client_class.kind = CodeDOM::CodeClassKind::RequestBuilder
    client_ns.add_class(client_class)

    klass = CodeDOM::CodeClass.new(name: "UserRequestBuilder")
    klass.kind = CodeDOM::CodeClassKind::RequestBuilder
    me_ns.add_class(klass)

    prop = CodeDOM::CodeProperty.new(name: "user")
    prop.kind = CodeDOM::CodePropertyKind::RequestBuilder
    ct = CodeDOM::CodeType.new(name: "UserRequestBuilder")
    ct.namespace_name = "ApiClient.me"
    prop.type = ct
    client_class.add_property(prop)

    CrystalRefiner.refine(root_ns)

    path = renderer.render_to_file(client_class, client_ns)
    content = File.read(path)

    content.should contain("def user : Me::UserRequestBuilder")
    content.should contain("Me::UserRequestBuilder.new(@path_parameters, @request_adapter)")
  end
end
