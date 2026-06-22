require "./deserialize"
require "yaml"

class Serde::YamlDeserializer
  include Serde::Deserializer

  @data : YAML::Any

  def initialize(content : Bytes)
    @data = YAML.parse(String.new(content))
  end

  protected def initialize_node(@data : YAML::Any); end

  def read_string : String
    @data.to_s
  end

  def read_bool : Bool
    @data.to_s == "true"
  end

  def read_i32 : Int32
    @data.to_s.to_i32
  end

  def read_i64 : Int64
    @data.to_s.to_i64
  end

  def read_f64 : Float64
    @data.to_s.to_f64
  end

  def read_null : Nil
    nil
  end

  def read_string_array : Array(String)
    [] of String
  end

  def read_object(& : String -> _) : Nil
    @data.as_h.each_key { |k| yield k }
  end

  def read_array(&) : Nil
    @data.as_a.each { yield }
  end

  def skip : Nil; end

  def read_field(key : String) : Deserializer
    h = @data.as_h?
    raise "not a YAML mapping" unless h
    child = h[key]?
    raise "field '#{key}' not found" unless child
    d = YamlDeserializer.allocate
    d.initialize_node(child)
    d
  end

  def has_field(key : String) : Bool
    @data.as_h?.try(&.has_key?(key)) || false
  end

  def field_names : Array(String)
    @data.as_h?.try(&.keys.map(&.to_s)) || [] of String
  end
end
