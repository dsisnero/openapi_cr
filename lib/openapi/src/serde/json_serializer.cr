require "./serialize"
require "json"

class Serde::JsonSerializer
  include Serde::Serializer

  @io : IO::Memory?
  @builder : JSON::Builder

  def initialize(io : IO? = nil)
    if io
      @io = nil
      @builder = JSON::Builder.new(io)
    else
      mem = IO::Memory.new
      @io = mem
      @builder = JSON::Builder.new(mem)
    end
    @builder.start_document
    @builder.start_object
  end

  def write_null(key : String) : Nil
    @builder.field(key, nil)
  end

  def write_bool(key : String, value : Bool) : Nil
    @builder.field(key, value)
  end

  def write_i32(key : String, value : Int32) : Nil
    @builder.field(key, value)
  end

  def write_i64(key : String, value : Int64) : Nil
    @builder.field(key, value)
  end

  def write_f64(key : String, value : Float64) : Nil
    @builder.field(key, value)
  end

  def write_string(key : String, value : String) : Nil
    @builder.field(key, value)
  end

  def write_object(key : String, value : Serialize) : Nil
    @builder.field(key) do
      @builder.start_object
      value.serialize(self)
      @builder.end_object
    end
  end

  def write_string_array(key : String, values : Array(String)) : Nil
    @builder.field(key) do
      @builder.start_array
      values.each { |v| @builder.string(v) }
      @builder.end_array
    end
  end

  def write_i32_array(key : String, values : Array(Int32)) : Nil
    @builder.field(key) do
      @builder.start_array
      values.each { |v| @builder.number(v) }
      @builder.end_array
    end
  end

  def write_i64_array(key : String, values : Array(Int64)) : Nil
    @builder.field(key) do
      @builder.start_array
      values.each { |v| @builder.number(v) }
      @builder.end_array
    end
  end

  def write_f64_array(key : String, values : Array(Float64)) : Nil
    @builder.field(key) do
      @builder.start_array
      values.each { |v| @builder.number(v) }
      @builder.end_array
    end
  end

  def write_object_array(key : String, values : Array(Serialize)) : Nil
    @builder.field(key) do
      @builder.start_array
      values.each do |v|
        @builder.start_object
        v.serialize(self)
        @builder.end_object
      end
      @builder.end_array
    end
  end

  def to_io : Nil
    @builder.end_object
    @builder.end_document
    @builder.flush
  end

  def to_bytes : Bytes
    to_io
    if io = @io
      io.to_slice
    else
      Bytes.empty
    end
  end
end
