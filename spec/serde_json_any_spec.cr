require "./spec_helper"
require "../src/serde"
require "json"

struct HasJsonAny
  include Serde::Auto

  property name : String
  property permissions : JSON::Any?
  property meta : JSON::Any
end

describe "Serde::Auto JSON::Any fields" do
  it "deserializes object-valued nullable and required JSON::Any fields" do
    obj = HasJsonAny.from_json(%({"name":"x","permissions":{"admin":true},"meta":{"k":1}}))

    obj.permissions.not_nil!["admin"].as_bool.should be_true
    obj.meta["k"].as_i.should eq(1)
  end

  it "deserializes array and scalar JSON::Any values" do
    obj = HasJsonAny.from_json(%({"name":"y","permissions":[1,2,3],"meta":"hello"}))

    obj.permissions.not_nil!.as_a.map(&.as_i).should eq([1, 2, 3])
    obj.meta.as_s.should eq("hello")
  end
end
