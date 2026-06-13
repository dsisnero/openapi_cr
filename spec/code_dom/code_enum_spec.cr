require "../spec_helper"

include OpenapiGenerator::CodeDOM

describe CodeEnum do
  describe "#initialize" do
    it "creates an enum with documentation" do
      enum_def = CodeEnum.new(name: "MyEnum")
      enum_def.name.should eq("MyEnum")
      enum_def.documentation.should_not be_nil
    end

    it "flags default to false" do
      enum_def = CodeEnum.new(name: "MyEnum")
      enum_def.flags?.should be_false
    end

    it "access defaults to Public" do
      enum_def = CodeEnum.new(name: "MyEnum")
      enum_def.access.should eq(AccessModifier::Public)
    end
  end

  describe "#add_option" do
    it "adds enum options preserving order" do
      enum_def = CodeEnum.new(name: "MyEnum")
      opt1 = CodeEnumOption.new(name: "Option1")
      opt2 = CodeEnumOption.new(name: "Option2")
      opt3 = CodeEnumOption.new(name: "Option3")
      enum_def.add_option(opt1, opt2, opt3)
      names = enum_def.options.map(&.name)
      names.should eq(["Option1", "Option2", "Option3"])
    end

    it "sets parent on options" do
      enum_def = CodeEnum.new(name: "MyEnum")
      opt = CodeEnumOption.new(name: "Option1")
      enum_def.add_option(opt)
      opt.parent.should eq(enum_def)
    end
  end

  describe "#flags?" do
    it "can be set to true" do
      enum_def = CodeEnum.new(name: "FlagsEnum")
      enum_def.flags = true
      enum_def.flags?.should be_true
    end
  end

  describe "#documentation" do
    it "can have description template" do
      enum_def = CodeEnum.new(name: "Enum")
      enum_def.documentation.description_template = "some description"
      enum_def.documentation.description_template.should eq("some description")
    end
  end

  describe "integration with CodeNamespace" do
    it "can be added to a namespace" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("TestNS")
      enum_def = CodeEnum.new(name: "Status")
      enum_def.documentation.description_template = "some description"
      enum_def.flags = true
      result = ns.add_enum(enum_def)
      result.size.should eq(1)
      result.first.name.should eq("Status")
      result.first.flags?.should be_true
    end
  end
end
