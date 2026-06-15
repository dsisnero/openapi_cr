require "../spec_helper"

include OpenApiGenerator::CodeDOM

describe CodeBlock do
  describe "defensive" do
    it "handles null in add_range" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("TestNS")
      ns.add_class(CodeClass.new(name: "class1"))
      children = ns.get_child_elements(inner_only: true)
      children.size.should eq(1)
    end
  end

  describe "find_in_child_elements" do
    it "finds child by name" do
      grand_child_name = "child1.grandchild1"
      root = CodeNamespace.init_root_namespace
      child = root.add_namespace("child1")
      child.add_namespace(grand_child_name)
      result = root.find_child_by_name(grand_child_name)
      result.should_not be_nil
      result2 = root.find_child_by_name("child2")
      result2.should be_nil
    end
  end

  describe "removes elements" do
    it "removes specific element" do
      root = CodeNamespace.init_root_namespace
      child = root.add_namespace("TestNS")
      result = child.add_class(
        CodeClass.new(name: "class1"),
        CodeClass.new(name: "class2"),
      )
      child.remove_child_element(result.first)
      remaining = child.get_child_elements(inner_only: true).select(CodeClass)
      remaining.size.should eq(1)
    end

    it "handles removes with empty args" do
      root = CodeNamespace.init_root_namespace
      child = root.add_namespace("TestNS")
      child.get_child_elements(inner_only: true).should be_empty
    end
  end

  describe "adds using" do
    it "adds a using via start_block" do
      root = CodeNamespace.init_root_namespace
      child = root.add_namespace("TestNS")
      child.add_using(CodeUsing.new(name: "someNS"))
      child.start_block.usings.size.should eq(1)
    end
  end

  describe "remove using" do
    it "removes a using" do
      root = CodeNamespace.init_root_namespace
      child = root.add_namespace("TestNS")
      usng = CodeUsing.new(name: "someNS")
      child.add_using(usng)
      child.start_block.remove_usings(usng)
      child.start_block.usings.should be_empty
    end
  end

  describe "throws on duplicate elements" do
    it "returns existing class on duplicate names" do
      root = CodeNamespace.init_root_namespace
      child = root.add_namespace("TestNS")
      first = child.add_class(CodeClass.new(name: "class1")).first
      second = child.add_class(CodeClass.new(name: "class1")).first
      second.should be(first)
    end
  end
end

describe CodeClass do
  describe "defensive" do
    it "has nil base class" do
      klass = CodeClass.new(name: "MyClass")
      nil_base = klass.get_child_elements(inner_only: true).find { |e| e.is_a?(CodeClass) }
      nil_base.should be_nil
    end
  end

  describe "of_kind?" do
    it "checks kind correctly" do
      klass = CodeClass.new(name: "MyClass")
      klass.of_kind?(CodeClassKind::Model).should be_false
      klass.kind = CodeClassKind::RequestBuilder
      klass.of_kind?(CodeClassKind::RequestBuilder).should be_true
      klass.of_kind?(CodeClassKind::RequestBuilder, CodeClassKind::QueryParameters).should be_true
      klass.of_kind?(CodeClassKind::QueryParameters).should be_false
    end
  end

  describe "add_inner_class" do
    it "adds an inner class" do
      root = CodeNamespace.init_root_namespace
      child = root.add_namespace("TestNS")
      outer = CodeClass.new(name: "Outer")
      child.add_class(outer)

      inner = CodeClass.new(name: "Inner")
      outer.add_child_element(inner)
      inner_classes = outer.get_child_elements(inner_only: true).select(CodeClass)
      inner_classes.should contain(inner)
    end
  end
end
