require "../spec_helper"

include OpenApiGenerator::CodeDOM

describe CodeEnum do
  describe "#initialize" do
    it "creates an enum with documentation" do
      enum_def = CodeEnum.new(name: "MyEnum")
      enum_def.name.should eq("MyEnum")
      enum_def.documentation.should_not be_nil
    end

    it "has flags defaulting to false" do
      enum_def = CodeEnum.new(name: "MyEnum")
      enum_def.flags?.should be_false
    end
  end

  describe "#add_option" do
    it "adds enum options" do
      enum_def = CodeEnum.new(name: "MyEnum")
      opt1 = CodeEnumOption.new(name: "Option1")
      opt2 = CodeEnumOption.new(name: "Option2")
      enum_def.add_option(opt1, opt2)
      enum_def.options.size.should eq(2)
    end

    it "preserves insertion order" do
      enum_def = CodeEnum.new(name: "MyEnum")
      opt1 = CodeEnumOption.new(name: "First")
      opt2 = CodeEnumOption.new(name: "Second")
      opt3 = CodeEnumOption.new(name: "Third")
      enum_def.add_option(opt1, opt2, opt3)
      names = enum_def.options.map(&.name)
      names.should eq(["First", "Second", "Third"])
    end

    it "sets parent on options" do
      enum_def = CodeEnum.new(name: "MyEnum")
      opt = CodeEnumOption.new(name: "Option1")
      enum_def.add_option(opt)
      opt.parent.should eq(enum_def)
    end
  end

  describe "#flags?" do
    it "can be set" do
      enum_def = CodeEnum.new(name: "FlagsEnum")
      enum_def.flags = true
      enum_def.flags?.should be_true
    end
  end
end

describe CodeNamespace do
  describe ".init_root_namespace" do
    it "creates a root namespace" do
      root = CodeNamespace.init_root_namespace
      root.should_not be_nil
      root.name.should eq("")
    end
  end

  describe "#initialize" do
    it "has documentation" do
      ns = CodeNamespace.new(name: "MyNS")
      ns.documentation.should_not be_nil
    end
  end

  describe "#name" do
    it "syncs name to start_block" do
      ns = CodeNamespace.new(name: "MyNS")
      ns.name.should eq("MyNS")
      ns.start_block.name.should eq("MyNS")
    end
  end

  describe "#add_class" do
    it "adds a class to the namespace" do
      ns = CodeNamespace.new(name: "MyNS")
      klass = CodeClass.new(name: "MyClass")
      result = ns.add_class(klass)
      result.size.should eq(1)
      result.first.name.should eq("MyClass")
      klass.parent.should eq(ns)
    end
  end

  describe "#add_enum" do
    it "adds an enum to the namespace" do
      ns = CodeNamespace.new(name: "MyNS")
      enum_def = CodeEnum.new(name: "MyEnum")
      result = ns.add_enum(enum_def)
      result.size.should eq(1)
      result.first.name.should eq("MyEnum")
    end
  end

  describe "#classes" do
    it "returns added classes" do
      ns = CodeNamespace.new(name: "MyNS")
      klass = CodeClass.new(name: "MyClass")
      ns.add_class(klass)
      ns.classes.size.should eq(1)
    end
  end

  describe "#root_namespace" do
    it "returns self when no parent namespace" do
      ns = CodeNamespace.new(name: "MyNS")
      ns.root_namespace.should eq(ns)
    end

    it "returns root when parent namespace exists" do
      root = CodeNamespace.new(name: "root")
      child = CodeNamespace.new(name: "child")
      child.parent = root
      child.root_namespace.should eq(root)
    end
  end

  describe "#find_namespace_by_name" do
    it "returns self if names match" do
      ns = CodeNamespace.new(name: "MyNS")
      ns.find_namespace_by_name("MyNS").should eq(ns)
    end

    it "returns nil when not found" do
      ns = CodeNamespace.new(name: "MyNS")
      ns.find_namespace_by_name("OtherNS").should be_nil
    end
  end

  describe "#parent_of?" do
    it "returns true for child namespace" do
      parent = CodeNamespace.new(name: "com")
      child = CodeNamespace.new(name: "com.example")
      parent.parent_of?(child).should be_true
    end

    it "returns false for unrelated namespace" do
      ns1 = CodeNamespace.new(name: "com")
      ns2 = CodeNamespace.new(name: "org")
      ns1.parent_of?(ns2).should be_false
    end

    it "returns false for same namespace" do
      ns = CodeNamespace.new(name: "com")
      ns.parent_of?(ns).should be_false
    end
  end
end
