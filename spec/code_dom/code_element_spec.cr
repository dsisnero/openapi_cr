require "../spec_helper"

include OpenapiCr::CodeDOM

# Concrete subclass for testing abstract CodeElement
class TestElement < CodeElement
  property child_elements : Array(CodeElement) = [] of CodeElement

  def get_child_elements(inner_only : Bool = false) : Array(CodeElement)
    child_elements
  end
end

class GrandparentElement < CodeElement
end

class ParentElement < CodeElement
end

class ChildElement < CodeElement
end

describe CodeElement do
  describe "#name" do
    it "defaults to empty string" do
      elem = TestElement.new
      elem.name.should eq("")
    end

    it "can be set and read" do
      elem = TestElement.new
      elem.name = "foo"
      elem.name.should eq("foo")
    end
  end

  describe "#parent" do
    it "defaults to nil" do
      elem = TestElement.new
      elem.parent.should be_nil
    end

    it "can be set" do
      parent = TestElement.new
      child = TestElement.new
      child.parent = parent
      child.parent.should eq(parent)
    end
  end

  describe "#is_child_of" do
    it "returns true when element is direct child" do
      parent = TestElement.new(name: "parent")
      child = TestElement.new(name: "child")
      child.parent = parent
      child.is_child_of(parent).should be_true
    end

    it "returns true for transitive parent relationship" do
      root = TestElement.new(name: "root")
      mid = TestElement.new(name: "mid")
      leaf = TestElement.new(name: "leaf")
      mid.parent = root
      leaf.parent = mid
      leaf.is_child_of(root).should be_true
    end

    it "returns false with immediate_only when only transitive" do
      root = TestElement.new(name: "root")
      mid = TestElement.new(name: "mid")
      leaf = TestElement.new(name: "leaf")
      mid.parent = root
      leaf.parent = mid
      leaf.is_child_of(root, immediate_only: true).should be_false
    end

    it "returns false when element is unrelated" do
      a = TestElement.new(name: "a")
      b = TestElement.new(name: "b")
      a.is_child_of(b).should be_false
    end

    it "raises on nil argument" do
      elem = TestElement.new(name: "elem")
      expect_raises(ArgumentError) do
        elem.is_child_of(nil)
      end
    end
  end

  describe "#get_immediate_parent_of_type" do
    it "returns self when self matches type" do
      elem = TestElement.new(name: "elem")
      elem.get_immediate_parent_of_type(TestElement).should eq(elem)
    end

    it "finds parent of specified type" do
      grandparent = GrandparentElement.new(name: "gp")
      parent = ParentElement.new(name: "p")
      child = ChildElement.new(name: "c")
      child.parent = parent
      parent.parent = grandparent
      child.get_immediate_parent_of_type(ParentElement).should eq(parent)
    end

    it "finds transitive parent of specified type" do
      grandparent = GrandparentElement.new(name: "gp")
      parent = ParentElement.new(name: "p")
      child = ChildElement.new(name: "c")
      child.parent = parent
      parent.parent = grandparent
      child.get_immediate_parent_of_type(GrandparentElement).should eq(grandparent)
    end

    it "raises when no parent has the specified type" do
      parent = TestElement.new(name: "parent")
      child = TestElement.new(name: "child")
      child.parent = parent
      expect_raises(Exception) do
        child.get_immediate_parent_of_type(String)
      end
    end
  end

  describe "#get_namespace_depth" do
    it "returns 0 when no parent" do
      elem = TestElement.new
      elem.get_namespace_depth.should eq(0)
    end

    it "returns 0 for single-level parentage (no namespace)" do
      parent = TestElement.new
      child = TestElement.new
      child.parent = parent
      child.get_namespace_depth.should eq(0)
    end
  end

  describe "#get_child_elements" do
    it "returns empty array by default" do
      elem = TestElement.new
      elem.get_child_elements.should eq([] of CodeElement)
    end
  end

  describe "#ensure_elements_are_children" do
    it "sets parent on child elements when parent is nil" do
      parent = TestElement.new(name: "parent")
      child = TestElement.new(name: "child")
      parent.ensure_elements_are_children(child)
      child.parent.should eq(parent)
    end

    it "does not change parent when already set to self" do
      parent = TestElement.new(name: "parent")
      child = TestElement.new(name: "child")
      child.parent = parent
      parent.ensure_elements_are_children(child)
      child.parent.should eq(parent)
    end

    it "reparents child when parent is different" do
      old_parent = TestElement.new(name: "old_parent")
      new_parent = TestElement.new(name: "new_parent")
      child = TestElement.new(name: "child")
      child.parent = old_parent
      new_parent.ensure_elements_are_children(child)
      child.parent.should eq(new_parent)
    end

    it "handles nil elements gracefully" do
      parent = TestElement.new(name: "parent")
      parent.ensure_elements_are_children(nil)
    end
  end
end
