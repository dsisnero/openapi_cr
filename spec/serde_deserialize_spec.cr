require "./spec_helper"
require "../src/serde"
require "json"

struct ManyProps
  include Serde::Auto

  property id : String
  property name : String
  property age : Int32?
  property active : Bool
  property score : Float64?
  property tags : Array(String)?
end

describe "Serde::Auto deserialize (allocate+setters)" do
  it "deserializes a model with many properties via deserialize" do
    body = %({"id":"abc","name":"test","age":25,"active":true,"score":4.5,"tags":["a","b"]})
    deser = Serde::JsonDeserializer.new(body.to_slice)
    obj = ManyProps.deserialize(deser)
    obj.id.should eq("abc")
    obj.name.should eq("test")
    obj.age.should eq(25)
    obj.active.should eq(true)
    obj.score.should eq(4.5)
    obj.tags.should eq(["a", "b"])
  end
end
