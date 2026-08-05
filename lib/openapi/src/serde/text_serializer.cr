require "./serialize"

class Serde::TextSerializer
  include Serde::Serializer

  @io : IO

  def initialize(io : IO? = nil)
    @io = io || IO::Memory.new
  end

  def write_string(key : String, value : String) : Nil
    @io << value
  end

  def write_bool(key : String, value : Bool) : Nil
    @io << value.to_s
  end

  def write_i32(key : String, value : Int32) : Nil
    @io << value.to_s
  end

  def write_i64(key : String, value : Int64) : Nil
    @io << value.to_s
  end

  def write_f64(key : String, value : Float64) : Nil
    @io << value.to_s
  end

  def write_null(key : String) : Nil; end

  def write_object(key : String, value : Serialize) : Nil; end

  def write_string_array(key : String, values : Array(String)) : Nil
    values.each { |v| @io << v }
  end

  def write_i32_array(key : String, values : Array(Int32)) : Nil
    values.each { |v| @io << v.to_s }
  end

  def write_i64_array(key : String, values : Array(Int64)) : Nil
    values.each { |v| @io << v.to_s }
  end

  def write_f64_array(key : String, values : Array(Float64)) : Nil
    values.each { |v| @io << v.to_s }
  end

  def write_object_array(key : String, values : Array(Serialize)) : Nil; end

  def to_io : Nil
    @io.flush
  end

  def to_bytes : Bytes
    to_io
    if mem = @io.as?(IO::Memory)
      mem.to_slice
    else
      Bytes.empty
    end
  end
end

class Serde::TextDeserializer
  include Serde::Deserializer

  @text : String

  def initialize(content : Bytes)
    @text = String.new(content)
  end

  def read_string : String
    @text
  end

  def read_bool : Bool
    @text.downcase == "true"
  end

  def read_i32 : Int32
    @text.to_i32
  end

  def read_i64 : Int64
    @text.to_i64
  end

  def read_f64 : Float64
    @text.to_f64
  end

  def read_null : Nil; end

  def read_string_array : Array(String)
    [@text]
  end

  def read_object(& : String -> _) : Nil; end

  def read_array(&) : Nil
    yield
  end

  def skip : Nil; end

  def read_field(key : String) : Deserializer
    self
  end

  def has_field(key : String) : Bool
    false
  end

  def field_names : Array(String)
    [] of String
  end
end
