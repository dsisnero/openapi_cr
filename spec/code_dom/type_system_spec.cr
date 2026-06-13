require "../spec_helper"

include OpenapiGenerator::CodeDOM

describe CodeTypeBase do
  describe "#initialize" do
    it "has default values" do
      type = CodeType.new(name: "MyType")
      type.action_of.should be_false
      type.nullable?.should be_true
      type.collection_kind.should eq(CodeTypeCollectionKind::None)
      type.collection?.should be_false
      type.array?.should be_false
    end
  end

  describe "#collection_kind" do
    it "reports collection when Array" do
      type = CodeType.new(name: "MyList")
      type.collection_kind = CodeTypeCollectionKind::Array
      type.collection?.should be_true
      type.array?.should be_true
    end
  end
end

describe CodeType do
  describe "#name" do
    it "returns own name when type definition is nil" do
      type = CodeType.new(name: "String")
      type.name.should eq("String")
    end

    it "returns type definition name when not external" do
      type = CodeType.new(name: "")
      klass = CodeClass.new(name: "MyClass")
      type.type_definition = klass
      type.name.should eq("MyClass")
    end

    it "returns own name when external" do
      type = CodeType.new(name: "String")
      klass = CodeClass.new(name: "MyClass")
      type.type_definition = klass
      type.external = true
      type.name.should eq("String")
    end

    it "setting name updates type definition when not external" do
      type = CodeType.new(name: "")
      klass = CodeClass.new(name: "OldName")
      type.type_definition = klass
      type.name = "NewName"
      klass.name.should eq("NewName")
    end
  end

  describe "#generic_type_parameter_values" do
    it "adds generic type parameters" do
      type = CodeType.new(name: "List")
      arg = CodeType.new(name: "String")
      type.add_generic_type_parameter_value(arg)
      type.generic_type_parameter_values.size.should eq(1)
      type.generic_type_parameter_values.first.name.should eq("String")
      arg.parent.should eq(type)
    end
  end
end

describe CodeUnionType do
  describe "#add_type" do
    it "adds types" do
      union = CodeUnionType.new(name: "UnionType")
      type1 = CodeType.new(name: "A")
      type2 = CodeType.new(name: "B")
      union.add_type(type1, type2)
      union.types.size.should eq(2)
    end

    it "raises on duplicate" do
      union = CodeUnionType.new(name: "UnionType")
      type1 = CodeType.new(name: "A")
      union.add_type(type1)
      expect_raises(Exception) do
        union.add_type(type1)
      end
    end
  end

  describe "#contains_type?" do
    it "returns true for added type" do
      union = CodeUnionType.new(name: "UnionType")
      type1 = CodeType.new(name: "A")
      union.add_type(type1)
      union.contains_type?(type1).should be_true
    end
  end

  describe "#discriminator_information" do
    it "creates lazy default" do
      union = CodeUnionType.new(name: "UnionType")
      union.discriminator_information.should_not be_nil
    end
  end
end

describe CodeIntersectionType do
  describe "#add_type" do
    it "adds types" do
      intersection = CodeIntersectionType.new(name: "IntersectionType")
      type1 = CodeType.new(name: "A")
      intersection.add_type(type1)
      intersection.types.size.should eq(1)
    end
  end
end
