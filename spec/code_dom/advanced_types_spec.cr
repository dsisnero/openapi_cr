require "../spec_helper"

include OpenApiGenerator::CodeDOM

describe CodeInterface do
  describe "#initialize" do
    it "creates an interface with default kind" do
      iface = CodeInterface.new(name: "MyInterface")
      iface.name.should eq("MyInterface")
      iface.kind.should eq(CodeInterfaceKind::Custom)
    end
  end

  describe "#kind" do
    it "can be set" do
      iface = CodeInterface.new(name: "MyInterface")
      iface.kind = CodeInterfaceKind::Model
      iface.kind.should eq(CodeInterfaceKind::Model)
    end
  end

  describe "#add_property" do
    it "adds a property" do
      iface = CodeInterface.new(name: "MyInterface")
      prop = CodeProperty.new(name: "myProp")
      iface.add_property(prop)
      iface.properties.size.should eq(1)
    end
  end

  describe "#add_method" do
    it "adds a method" do
      iface = CodeInterface.new(name: "MyInterface")
      meth = CodeMethod.new(name: "myMethod")
      iface.add_method(meth)
      iface.methods.size.should eq(1)
    end
  end
end

describe CodeFunction do
  describe "#initialize" do
    it "requires a static method in a class" do
      parent_class = CodeClass.new(name: "MyClass")
      meth = CodeMethod.new(name: "MyMethod")
      meth.static = true
      meth.parent = parent_class
      func = CodeFunction.new(meth)
      func.original_local_method.should eq(meth)
      func.original_method_parent_class.should eq(parent_class)
    end

    it "raises if method is not static" do
      parent_class = CodeClass.new(name: "MyClass")
      meth = CodeMethod.new(name: "MyMethod")
      meth.parent = parent_class
      expect_raises(Exception) do
        CodeFunction.new(meth)
      end
    end
  end

  describe "#name" do
    it "delegates to original method" do
      parent_class = CodeClass.new(name: "MyClass")
      meth = CodeMethod.new(name: "MyMethod")
      meth.static = true
      meth.parent = parent_class
      func = CodeFunction.new(meth)
      func.name.should eq("MyMethod")
    end

    it "setting name updates original method" do
      parent_class = CodeClass.new(name: "MyClass")
      meth = CodeMethod.new(name: "OldName")
      meth.static = true
      meth.parent = parent_class
      func = CodeFunction.new(meth)
      func.name = "NewName"
      meth.name.should eq("NewName")
    end
  end
end

describe CodeConstant do
  describe "#initialize" do
    it "has default kind" do
      c = CodeConstant.new(name: "Const1")
      c.kind.should eq(CodeConstantKind::QueryParametersMapper)
      c.name.should eq("Const1")
    end
  end

  describe "#start_block" do
    it "has a start block" do
      c = CodeConstant.new(name: "Const1")
      c.start_block.should_not be_nil
      c.start_block.parent.should eq(c)
    end
  end

  describe "#add_using" do
    it "adds a using" do
      c = CodeConstant.new(name: "Const1")
      using = CodeUsing.new(name: "System")
      c.add_using(using)
      c.start_block.usings.size.should eq(1)
    end
  end
end

describe CodeIndexer do
  describe "#initialize" do
    it "has documentation" do
      indexer = CodeIndexer.new(name: "idx")
      indexer.documentation.should_not be_nil
    end
  end

  describe "#return_type" do
    it "can be set and read" do
      indexer = CodeIndexer.new(name: "idx")
      type = CodeType.new(name: "String")
      indexer.return_type = type
      indexer.return_type.should eq(type)
    end
  end

  describe "#index_parameter" do
    it "can be set and read" do
      indexer = CodeIndexer.new(name: "idx")
      param = CodeParameter.new(name: "key")
      indexer.index_parameter = param
      indexer.index_parameter.should eq(param)
    end
  end

  describe "#legacy_indexer?" do
    it "defaults to false" do
      indexer = CodeIndexer.new(name: "idx")
      indexer.legacy_indexer?.should be_false
    end

    it "can be set" do
      indexer = CodeIndexer.new(name: "idx")
      indexer.legacy_indexer = true
      indexer.legacy_indexer?.should be_true
    end
  end
end

describe CodeFile do
  describe "#initialize" do
    it "creates a file" do
      file = CodeFile.new(name: "MyFile.cs")
      file.name.should eq("MyFile.cs")
    end
  end

  describe "#classes / #interfaces / #enums / #constants" do
    it "returns empty by default" do
      file = CodeFile.new(name: "test.cs")
      file.classes.should be_empty
      file.interfaces.should be_empty
      file.enums.should be_empty
      file.constants.should be_empty
    end
  end
end
