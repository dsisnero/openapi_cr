require "./serialize"
require "uri"

class Serde::FormSerializer
  include Serde::Serializer

  @params : Array(String)

  def initialize(io : IO? = nil)
    @params = [] of String
  end

  def write_string(key : String, value : String) : Nil
    @params << "#{URI.encode_www_form(key)}=#{URI.encode_www_form(value)}"
  end

  def write_bool(key : String, value : Bool) : Nil
    @params << "#{URI.encode_www_form(key)}=#{value}"
  end

  def write_i32(key : String, value : Int32) : Nil
    @params << "#{URI.encode_www_form(key)}=#{value}"
  end

  def write_i64(key : String, value : Int64) : Nil
    @params << "#{URI.encode_www_form(key)}=#{value}"
  end

  def write_f64(key : String, value : Float64) : Nil
    @params << "#{URI.encode_www_form(key)}=#{value}"
  end

  def write_null(key : String) : Nil
  end

  def write_object(key : String, value : Serialize) : Nil
  end

  def write_string_array(key : String, values : Array(String)) : Nil
    values.each { |v| @params << "#{URI.encode_www_form(key)}=#{URI.encode_www_form(v)}" }
  end

  def write_i32_array(key : String, values : Array(Int32)) : Nil
    values.each { |v| @params << "#{URI.encode_www_form(key)}=#{v}" }
  end

  def write_i64_array(key : String, values : Array(Int64)) : Nil
    values.each { |v| @params << "#{URI.encode_www_form(key)}=#{v}" }
  end

  def write_f64_array(key : String, values : Array(Float64)) : Nil
    values.each { |v| @params << "#{URI.encode_www_form(key)}=#{v}" }
  end

  def write_object_array(key : String, values : Array(Serialize)) : Nil
  end

  def to_io : Nil
  end

  def to_bytes : Bytes
    @params.join("&").to_slice
  end
end
