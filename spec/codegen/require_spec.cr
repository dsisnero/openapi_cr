require "../spec_helper"

include OpenApiGenerator
include OpenApiGenerator::CodeDOM

describe "Cross-file require generation" do
  it "inserts require for referenced type in different namespace" do
    root = CodeNamespace.init_root_namespace
    ns1 = root.add_namespace("users")
    ns2 = root.add_namespace("users.item")

    # Create the target class (in sub-namespace)
    klass2 = CodeClass.new(name: "UsernameItemRequestBuilder")
    klass2.kind = CodeClassKind::RequestBuilder
    ns2.add_class(klass2)

    # Create the source class (references target via indexer)
    klass1 = CodeClass.new(name: "UsersRequestBuilder")
    klass1.kind = CodeClassKind::RequestBuilder
    ns1.add_class(klass1)

    indexer = CodeIndexer.new(name: "test-indexer")
    indexer.return_type = CodeType.new(name: "UsernameItemRequestBuilder")
    param = CodeParameter.new(name: "username")
    param.type = CodeType.new(name: "String")
    indexer.index_parameter = param
    klass1.add_child_element(indexer)

    # Render
    renderer = Codegen::CodeRenderer.new("/tmp/test_requires")
    renderer.render_namespace(root)

    # Read the generated file
    content = File.read("/tmp/test_requires/users/users_request_builder.cr")
    content.should contain("require \"./item/username_item_request_builder\"")
  end
end
