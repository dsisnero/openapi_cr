require "../spec_helper"

include OpenApiGenerator::CodeDOM

class TestCodeBlock < CodeBlock
  def add_child(element : CodeElement)
    add_range(element)
  end
end

describe CodeBlock do
  describe "#initialize" do
    it "creates start_block and end_block" do
      block = CodeBlock.new("test_block")
      block.name.should eq("test_block")
      block.start_block.should_not be_nil
      block.end_block.should_not be_nil
      block.start_block.parent.should eq(block)
      block.end_block.parent.should eq(block)
    end
  end

  describe "#get_child_elements" do
    it "returns start_block and end_block by default" do
      block = CodeBlock.new("test")
      children = block.get_child_elements
      children.size.should eq(2)
      children.should contain(block.start_block)
      children.should contain(block.end_block)
    end

    it "returns only inner children when inner_only is true" do
      block = TestCodeBlock.new("test")
      inner = CodeType.new(name: "inner1")
      block.add_child(inner)
      children = block.get_child_elements(inner_only: true)
      children.size.should eq(1)
      children.should contain(inner)
    end
  end

  describe "#add_using / #usings" do
    it "adds and retrieves usings via start_block" do
      block = CodeBlock.new("test")
      using1 = CodeUsing.new(name: "System")
      block.add_using(using1)
      block.usings.size.should eq(1)
      block.usings.should contain(using1)
    end
  end

  describe "#add_child" do
    it "adds elements as children" do
      block = TestCodeBlock.new("test")
      elem = CodeType.new(name: "child1")
      results = block.add_child(elem)
      results.size.should eq(1)
      results.first.name.should eq("child1")
      elem.parent.should eq(block)
    end

    it "returns existing element on duplicate names" do
      block = TestCodeBlock.new("test")
      elem1 = CodeType.new(name: "dup")
      elem2 = CodeType.new(name: "dup")
      block.add_child(elem1)
      result = block.add_child(elem2)
      result.first.should be(elem1)
    end
  end

  describe "#remove_child_element_by_name" do
    it "removes a child element by name" do
      block = TestCodeBlock.new("test")
      elem = CodeType.new(name: "RemoveMe")
      block.add_child(elem)
      block.remove_child_element_by_name("RemoveMe")
      children = block.get_child_elements(inner_only: true)
      children.should be_empty
    end
  end

  describe "#rename_child_element" do
    it "renames an existing child element" do
      block = TestCodeBlock.new("test")
      elem = CodeType.new(name: "old")
      block.add_child(elem)
      block.rename_child_element("old", "new")
      elem.name.should eq("new")
    end

    it "raises when element not found" do
      block = TestCodeBlock.new("test")
      expect_raises(Exception) do
        block.rename_child_element("nonexistent", "new")
      end
    end
  end

  describe "#find_child_by_name" do
    it "finds child by name" do
      block = TestCodeBlock.new("test")
      elem = CodeType.new(name: "MyType")
      block.add_child(elem)
      result = block.find_child_by_name("MyType")
      result.should_not be_nil
      result.should eq(elem)
    end

    it "returns nil when not found" do
      block = TestCodeBlock.new("test")
      result = block.find_child_by_name("nonexistent")
      result.should be_nil
    end
  end
end

describe BlockDeclaration do
  describe "#add_usings / #usings" do
    it "adds and retrieves usings" do
      decl = BlockDeclaration.new(name: "decl")
      using1 = CodeUsing.new(name: "System")
      decl.add_usings(using1)
      decl.usings.size.should eq(1)
      decl.usings.should contain(using1)
      using1.parent.should eq(decl)
    end
  end

  describe "#remove_usings" do
    it "removes a using" do
      decl = BlockDeclaration.new(name: "decl")
      using1 = CodeUsing.new(name: "System")
      decl.add_usings(using1)
      decl.remove_usings(using1)
      decl.usings.should be_empty
    end
  end
end
