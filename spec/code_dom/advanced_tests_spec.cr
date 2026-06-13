require "../spec_helper"

include OpenapiGenerator::CodeDOM

describe CodeFunction do
  describe "defensive" do
    it "requires a static method in a class" do
      parent_class = CodeClass.new(name: "MyClass")

      meth = CodeMethod.new(name: "method1", kind: CodeMethodKind::Custom)
      meth.return_type = CodeType.new(name: "string")
      meth.static = true
      meth.parent = parent_class

      func = CodeFunction.new(meth)
      func.should_not be_nil
      func.original_local_method.should eq(meth)
      func.original_method_parent_class.should eq(parent_class)
    end

    it "raises if method is not static" do
      parent_class = CodeClass.new(name: "MyClass")
      meth = CodeMethod.new(name: "method1", kind: CodeMethodKind::Custom)
      meth.parent = parent_class
      expect_raises(Exception) do
        CodeFunction.new(meth)
      end
    end

    it "raises if method has no parent class" do
      meth = CodeMethod.new(name: "method1", kind: CodeMethodKind::Custom)
      meth.static = true
      expect_raises(Exception) do
        CodeFunction.new(meth)
      end
    end
  end
end

describe CodeIndexer do
  describe "initialization" do
    it "initializes with properties" do
      indexer = CodeIndexer.new(name: "idx")
      indexer.documentation.description_template = "some description"
      indexer.return_type = CodeType.new(name: "string")
      indexer.index_parameter = CodeParameter.new(name: "param", kind: CodeParameterKind::Custom)

      indexer.name.should eq("idx")
      indexer.documentation.should_not be_nil
      indexer.return_type.should_not be_nil
      indexer.index_parameter.should_not be_nil

      if rp = indexer.return_type
        rp.name.should eq("string")
      end
      if ip = indexer.index_parameter
        ip.name.should eq("param")
      end
    end
  end
end

describe CodeType do
  describe "initialization" do
    it "creates with type properties" do
      type = CodeType.new(name: "type1")
      type.action_of = true
      type.collection_kind = CodeTypeCollectionKind::Array
      type.external = true
      type.nullable = true
      type.type_definition = CodeClass.new(name: "class1")

      type.action_of.should be_true
      type.external?.should be_true
      type.nullable?.should be_true
      type.collection_kind.should eq(CodeTypeCollectionKind::Array)
      if td = type.type_definition
        td.name.should eq("class1")
      end
    end
  end

  describe "#all_types" do
    it "returns self in array" do
      type = CodeType.new(name: "type1")
      type.all_types.size.should eq(1)
      type.all_types.first.name.should eq("type1")
    end
  end

  describe "#name delegation" do
    it "returns type definition name when not external" do
      type = CodeType.new(name: "")
      klass = CodeClass.new(name: "DelegatedClass")
      type.type_definition = klass
      type.name.should eq("DelegatedClass")
    end

    it "returns own name when external" do
      type = CodeType.new(name: "String")
      klass = CodeClass.new(name: "DelegatedClass")
      type.type_definition = klass
      type.external = true
      type.name.should eq("String")
    end
  end
end

describe CodeUnionType do
  describe "add_type" do
    it "adds a subtype" do
      type = CodeUnionType.new(name: "type1")
      type.add_type(CodeType.new(name: "subtype"))
      type.types.size.should eq(1)
      type.all_types.size.should eq(1)
      type.all_types.first.name.should eq("subtype")
    end
  end
end
