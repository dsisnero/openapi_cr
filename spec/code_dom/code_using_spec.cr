require "../spec_helper"

include OpenApiGenerator::CodeDOM

describe CodeUsing do
  it "owns its declaration" do
    declaration = CodeType.new(name: "User")
    using_directive = CodeUsing.new(name: "Models")

    using_directive.declaration = declaration

    declaration.parent.should be(using_directive)
    using_directive.external?.should be_false
  end

  it "clones its declaration without cloning its type definition" do
    definition = CodeClass.new(name: "User")
    declaration = CodeType.new(name: "User", namespace_name: "Models")
    declaration.type_definition = definition
    declaration.external = false
    declaration.nullable = false
    declaration.collection_kind = CodeTypeCollectionKind::Array
    declaration.add_generic_type_parameter_value(CodeType.new(name: "String"))

    original = CodeUsing.new(name: "Models")
    original.alias_value = "SdkModels"
    original.erasable = true
    original.declaration = declaration

    clone = original.clone

    clone.should_not be(original)
    clone.name.should eq("Models")
    clone.alias_value.should eq("SdkModels")
    clone.erasable?.should be_true
    clone.parent.should eq(original.parent)
    clone.declaration.should_not be(declaration)
    clone.declaration.not_nil!.parent.should be(clone)
    clone.declaration.not_nil!.type_definition.should be(definition)
    clone.declaration.not_nil!.namespace_name.should eq("Models")
    clone.declaration.not_nil!.nullable?.should be_false
    clone.declaration.not_nil!.collection_kind.should eq(CodeTypeCollectionKind::Array)

    clone.declaration.not_nil!.add_generic_type_parameter_value(CodeType.new(name: "Int32"))
    declaration.generic_type_parameter_values.map(&.name).should eq(["String"])
  end
end
