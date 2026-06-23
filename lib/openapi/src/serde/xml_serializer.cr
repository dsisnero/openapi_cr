require "./serialize"
require "xml"

class Serde::XmlSerializer
  include Serde::Serializer

  @io : IO::Memory?
  @builder : XML::Builder

  def initialize(io : IO? = nil)
    if io
      @io = nil
      @builder = XML::Builder.new(io)
    else
      mem = IO::Memory.new
      @io = mem
      @builder = XML::Builder.new(mem)
    end
    @builder.start_document
  end

  def write_string(key : String, value : String) : Nil
    @builder.element(key) { @builder.text(value) }
  end

  def write_bool(key : String, value : Bool) : Nil
    write_string(key, value.to_s)
  end

  def write_i32(key : String, value : Int32) : Nil
    write_string(key, value.to_s)
  end

  def write_i64(key : String, value : Int64) : Nil
    write_string(key, value.to_s)
  end

  def write_f64(key : String, value : Float64) : Nil
    write_string(key, value.to_s)
  end

  def write_null(key : String) : Nil
  end

  def write_object(key : String, value : Serialize) : Nil
    @builder.element(key) { value.serialize(self) }
  end

  def write_string_array(key : String, values : Array(String)) : Nil
    values.each { |v| write_string(key, v) }
  end

  def write_i32_array(key : String, values : Array(Int32)) : Nil
    values.each { |v| write_i32(key, v) }
  end

  def write_i64_array(key : String, values : Array(Int64)) : Nil
    values.each { |v| write_i64(key, v) }
  end

  def write_f64_array(key : String, values : Array(Float64)) : Nil
    values.each { |v| write_f64(key, v) }
  end

  def write_object_array(key : String, values : Array(Serialize)) : Nil
    values.each { |v| write_object(key, v) }
  end

  def to_io : Nil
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
