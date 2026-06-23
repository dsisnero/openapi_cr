require "./spec_helper"

include Serde

struct Inner
  include Auto
  property value : String
end

struct Outer
  include Auto
  property name : String
  property inner : Inner?
end

describe "Serde::Auto from_yaml nilable complex" do
  it "deserializes nilable Serde::Serialize from YAML" do
    yaml = <<-YAML
    name: test
    inner:
      value: hello
    YAML
    obj = Outer.from_yaml(yaml)
    obj.name.should eq("test")
    obj.inner.should_not be_nil
    obj.inner.try(&.value).should eq("hello")
  end

  it "deserializes nilable Serde::Serialize (nil) from YAML" do
    obj = Outer.from_yaml("name: test\n")
    obj.name.should eq("test")
    obj.inner.should be_nil
  end
end
