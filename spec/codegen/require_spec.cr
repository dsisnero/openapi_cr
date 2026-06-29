require "../spec_helper"

include OpenApiGenerator
include OpenApiGenerator::CodeDOM

describe "Cross-file require generation" do
  it "inserts require for referenced type in different namespace" do
    root = CodeNamespace.init_root_namespace
    ns1 = root.add_namespace("users")
    ns2 = root.add_namespace("users.item")

    klass2 = CodeClass.new(name: "UsernameItemRequestBuilder")
    klass2.kind = CodeClassKind::RequestBuilder
    ns2.add_class(klass2)

    klass1 = CodeClass.new(name: "UsersRequestBuilder")
    klass1.kind = CodeClassKind::RequestBuilder
    ns1.add_class(klass1)

    indexer = CodeIndexer.new(name: "test-indexer")
    indexer.return_type = CodeType.new(name: "UsernameItemRequestBuilder")
    param = CodeParameter.new(name: "username")
    param.type = CodeType.new(name: "String")
    indexer.index_parameter = param
    klass1.add_child_element(indexer)

    renderer = Codegen::CodeRenderer.new("/tmp/test_requires")
    renderer.render_namespace(root)

    content = File.read("/tmp/test_requires/users/users_request_builder.cr")
    content.should contain("require \"./item/username_item_request_builder\"")
  end

  it "inserts require for model referencing Array(OtherModel) with Complex collection kind" do
    root = CodeNamespace.init_root_namespace
    ns = root.add_namespace("Models")

    # Create KeyValuePair model
    kvp = CodeClass.new(name: "KeyValuePair")
    kvp.kind = CodeClassKind::Model
    ns.add_class(kvp)

    # Create ServiceAnnouncementBase model
    # with property details : Array(KeyValuePair)?
    sab = CodeClass.new(name: "ServiceAnnouncementBase")
    sab.kind = CodeClassKind::Model

    detail_prop = CodeProperty.new(name: "details")
    ct = CodeType.new(name: "array")
    ct.collection_kind = CodeTypeCollectionKind::Complex
    ct.add_generic_type_parameter_value(CodeType.new(name: "KeyValuePair"))
    detail_prop.type = ct
    sab.add_property(detail_prop)

    # Also add a simple string property (shouldn't generate require)
    title_prop = CodeProperty.new(name: "title")
    title_prop.type = CodeType.new(name: "string")
    sab.add_property(title_prop)

    ns.add_class(sab)

    renderer = Codegen::CodeRenderer.new("/tmp/test_model_requires")
    renderer.render_namespace(root)

    content = File.read("/tmp/test_model_requires/models/service_announcement_base.cr")
    content.should contain("require \"./key_value_pair\"")
    content.should_not contain("key_value_pair_collection_response")
  end

  it "inserts require for model referencing a union type (CodeType pointing to union class)" do
    root = CodeNamespace.init_root_namespace
    ns = root.add_namespace("Models")

    # Create the union wrapper class
    union_class = CodeClass.new(name: "LocationLocationTypeUnion")
    union_class.kind = CodeClassKind::Model
    ns.add_class(union_class)

    # Create the main class that references the union type via a CodeType
    klass = CodeClass.new(name: "Location")
    klass.kind = CodeClassKind::Model

    prop = CodeProperty.new(name: "location_type")
    # Union types are stored as a CodeType pointing to the generated union class
    ct = CodeType.new(name: "LocationLocationTypeUnion")
    prop.type = ct
    klass.add_property(prop)

    ns.add_class(klass)

    renderer = Codegen::CodeRenderer.new("/tmp/test_union_requires")
    renderer.render_namespace(root)

    content = File.read("/tmp/test_union_requires/models/location.cr")
    content.should contain("require \"./location_location_type_union\"")
  end
end
