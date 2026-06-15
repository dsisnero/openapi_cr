require "../spec_helper"

include OpenApiGenerator::CodeDOM

class TestProprietableBlock < ProprietableBlock(CodePropertyKind, ProprietableBlockDeclaration)
end

describe ProprietableBlock do
  describe "#initialize" do
    it "sets name and syncs to start_block" do
      block = TestProprietableBlock.new(name: "MyBlock")
      block.name.should eq("MyBlock")
      block.start_block.name.should eq("MyBlock")
    end

    it "has default documentation" do
      block = TestProprietableBlock.new(name: "test")
      block.documentation.should_not be_nil
    end

    it "has default kind" do
      block = TestProprietableBlock.new(name: "test")
      block.kind.should eq(CodePropertyKind::Custom)
    end
  end

  describe "#kind" do
    it "can be set and read" do
      block = TestProprietableBlock.new(name: "test")
      block.kind = CodePropertyKind::RequestBuilder
      block.kind.should eq(CodePropertyKind::RequestBuilder)
    end
  end

  describe "#of_kind?" do
    it "returns true for matching kind" do
      block = TestProprietableBlock.new(name: "test")
      block.kind = CodePropertyKind::RequestBuilder
      block.of_kind?(CodePropertyKind::RequestBuilder).should be_true
    end

    it "returns false for non-matching kind" do
      block = TestProprietableBlock.new(name: "test")
      block.kind = CodePropertyKind::Custom
      block.of_kind?(CodePropertyKind::RequestBuilder).should be_false
    end
  end

  describe "#add_property" do
    it "adds a property and returns it" do
      block = TestProprietableBlock.new(name: "test")
      prop = CodeProperty.new(name: "myProp")
      result = block.add_property(prop)
      result.should contain(prop)
      prop.parent.should eq(block)
    end
  end

  describe "#add_method" do
    it "adds a method and returns it" do
      block = TestProprietableBlock.new(name: "test")
      meth = CodeMethod.new(name: "myMethod")
      result = block.add_method(meth)
      result.should contain(meth)
      meth.parent.should eq(block)
    end
  end

  describe "#properties" do
    it "returns added properties sorted by name" do
      block = TestProprietableBlock.new(name: "test")
      prop_b = CodeProperty.new(name: "bProp")
      prop_a = CodeProperty.new(name: "aProp")
      block.add_property(prop_b)
      block.add_property(prop_a)
      props = block.properties
      props.size.should eq(2)
      props[0].name.should eq("aProp")
      props[1].name.should eq("bProp")
    end
  end

  describe "#methods" do
    it "returns added methods sorted by name" do
      block = TestProprietableBlock.new(name: "test")
      meth_b = CodeMethod.new(name: "bMethod")
      meth_a = CodeMethod.new(name: "aMethod")
      block.add_method(meth_b)
      block.add_method(meth_a)
      methods = block.methods
      methods.size.should eq(2)
      methods[0].name.should eq("aMethod")
      methods[1].name.should eq("bMethod")
    end
  end

  describe "#get_property_of_kind" do
    it "returns property matching kind" do
      block = TestProprietableBlock.new(name: "test")
      prop = CodeProperty.new(name: "builder", kind: CodePropertyKind::RequestBuilder)
      block.add_property(prop)
      result = block.get_property_of_kind(CodePropertyKind::RequestBuilder)
      result.should eq(prop)
    end

    it "returns nil when no match" do
      block = TestProprietableBlock.new(name: "test")
      result = block.get_property_of_kind(CodePropertyKind::RequestBuilder)
      result.should be_nil
    end
  end

  describe "#remove_properties_of_kind" do
    it "removes properties of specified kind" do
      block = TestProprietableBlock.new(name: "test")
      prop = CodeProperty.new(name: "builder", kind: CodePropertyKind::RequestBuilder)
      block.add_property(prop)
      block.remove_properties_of_kind(CodePropertyKind::RequestBuilder)
      block.properties.should be_empty
    end
  end

  describe "#contains_member?" do
    it "returns true when member exists" do
      block = TestProprietableBlock.new(name: "test")
      prop = CodeProperty.new(name: "myProp")
      block.add_property(prop)
      block.contains_member?("myProp").should be_true
    end

    it "returns false when member does not exist" do
      block = TestProprietableBlock.new(name: "test")
      block.contains_member?("noSuchProp").should be_false
    end
  end
end

describe ProprietableBlockDeclaration do
  describe "#add_implements" do
    it "adds an implemented type" do
      decl = ProprietableBlockDeclaration.new(name: "decl")
      type = CodeType.new(name: "ISerializable")
      decl.add_implements(type)
      decl.implements.size.should eq(1)
      decl.implements[0].name.should eq("ISerializable")
      type.parent.should eq(decl)
    end
  end

  describe "#find_implement_by_name" do
    it "finds by name" do
      decl = ProprietableBlockDeclaration.new(name: "decl")
      type = CodeType.new(name: "ISerializable")
      decl.add_implements(type)
      result = decl.find_implement_by_name("ISerializable")
      result.should eq(type)
    end

    it "returns nil when not found" do
      decl = ProprietableBlockDeclaration.new(name: "decl")
      result = decl.find_implement_by_name("nonexistent")
      result.should be_nil
    end
  end

  describe "#remove_implements" do
    it "removes an implemented type" do
      decl = ProprietableBlockDeclaration.new(name: "decl")
      type = CodeType.new(name: "ISerializable")
      decl.add_implements(type)
      decl.remove_implements(type)
      decl.implements.should be_empty
    end
  end
end
