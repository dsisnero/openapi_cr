require "../spec_helper"

include OpenapiGenerator::CodeDOM

describe CodeParameter do
  describe "#initialize" do
    it "has default kind" do
      param = CodeParameter.new(name: "param1")
      param.kind.should eq(CodeParameterKind::Custom)
      param.name.should eq("param1")
    end

    it "accepts custom kind" do
      param = CodeParameter.new(name: "body", kind: CodeParameterKind::RequestBody)
      param.kind.should eq(CodeParameterKind::RequestBody)
    end
  end

  describe "#type" do
    it "can be set and read" do
      param = CodeParameter.new(name: "p")
      type = CodeType.new(name: "String")
      param.type = type
      param.type.should eq(type)
    end

    it "defaults to nil" do
      param = CodeParameter.new(name: "p")
      param.type.should be_nil
    end
  end

  describe "#wire_name" do
    it "returns name when no serialization name" do
      param = CodeParameter.new(name: "myParam")
      param.wire_name.should eq("myParam")
    end

    it "returns serialization name when set" do
      param = CodeParameter.new(name: "myParam")
      param.serialization_name = "my_param"
      param.wire_name.should eq("my_param")
    end
  end

  describe "#optional?" do
    it "defaults to false" do
      param = CodeParameter.new(name: "p")
      param.optional?.should be_false
    end

    it "can be set to true" do
      param = CodeParameter.new(name: "p")
      param.optional = true
      param.optional?.should be_true
    end
  end
end

describe CodeEnumOption do
  describe "#initialize" do
    it "has a name" do
      opt = CodeEnumOption.new(name: "Option1")
      opt.name.should eq("Option1")
    end
  end

  describe "#name_escaped?" do
    it "is false when no serialization name" do
      opt = CodeEnumOption.new(name: "Option1")
      opt.name_escaped?.should be_false
    end

    it "is true when serialization name is set" do
      opt = CodeEnumOption.new(name: "Option1")
      opt.serialization_name = "option_1"
      opt.name_escaped?.should be_true
    end
  end

  describe "#wire_name" do
    it "returns name when not escaped" do
      opt = CodeEnumOption.new(name: "Option1")
      opt.wire_name.should eq("Option1")
    end
  end
end

describe CodeProperty do
  describe "#initialize" do
    it "has default kind and documentation" do
      prop = CodeProperty.new(name: "myProp")
      prop.kind.should eq(CodePropertyKind::Custom)
      prop.documentation.should_not be_nil
    end
  end

  describe "#wire_name" do
    it "returns name when no serialization name" do
      prop = CodeProperty.new(name: "myProp")
      prop.wire_name.should eq("myProp")
    end
  end
end

describe CodeMethod do
  describe "#initialize" do
    it "has default kind and documentation" do
      meth = CodeMethod.new(name: "myMethod")
      meth.kind.should eq(CodeMethodKind::Custom)
      meth.documentation.should_not be_nil
    end
  end

  describe "#parameters" do
    it "returns empty by default" do
      meth = CodeMethod.new(name: "myMethod")
      meth.parameters.should be_empty
    end
  end

  describe "#add_parameter" do
    it "adds a parameter" do
      meth = CodeMethod.new(name: "myMethod")
      param = CodeParameter.new(name: "param1")
      result = meth.add_parameter(param)
      result.should contain(param)
      meth.parameters.size.should eq(1)
    end
  end

  describe "#async? / #static? / #abstract?" do
    it "default to false" do
      meth = CodeMethod.new(name: "m")
      meth.async?.should be_false
      meth.static?.should be_false
      meth.abstract?.should be_false
    end
  end
end
