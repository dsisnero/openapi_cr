require "./deserialize"
require "json"

class Serde::JsonDeserializer
  include Serde::Deserializer

  @data : JSON::Any

  def initialize(content : Bytes)
    @data = JSON.parse(String.new(content))
  end

  def initialize(@data : JSON::Any)
  end

  def read_string : String
    @data.as_s
  end

  def read_bool : Bool
    @data.as_bool
  end

  def read_i32 : Int32
    @data.as_i.to_i32
  end

  def read_i64 : Int64
    @data.as_i64
  end

  def read_f64 : Float64
    @data.as_f
  end

  def read_null : Nil
    nil
  end

  def read_string_array : Array(String)
    @data.as_a.map(&.as_s)
  end

  def read_object(& : String -> _) : Nil
    @data.as_h.each_key { |k| yield k }
  end

  def read_array(&) : Nil
    @data.as_a.each { yield }
  end

  def skip : Nil
  end

  def read_field(key : String) : Serde::Deserializer
    child = @data[key]?
    if child
      JsonDeserializer.new(child)
    else
      raise "field '#{key}' not found"
    end
  end

  def has_field(key : String) : Bool
    @data.as_h?.try(&.has_key?(key)) || false
  end

  def field_names : Array(String)
    @data.as_h?.try(&.keys) || [] of String
  end
end
