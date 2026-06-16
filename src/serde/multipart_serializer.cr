require "./serialize"
require "json"

module Serde
  class MultipartSerializer
    include Serializer

    @io : IO::Memory
    @boundary : String

    def initialize(@io : IO::Memory = IO::Memory.new)
      @boundary = "----SerdeBoundary#{Random::Secure.hex(16)}"
    end

    def write_null(key : String) : Nil
      write_part(key, "", "text/plain")
    end

    def write_bool(key : String, value : Bool) : Nil
      write_part(key, value.to_s, "text/plain")
    end

    def write_i32(key : String, value : Int32) : Nil
      write_part(key, value.to_s, "text/plain")
    end

    def write_i64(key : String, value : Int64) : Nil
      write_part(key, value.to_s, "text/plain")
    end

    def write_f64(key : String, value : Float64) : Nil
      write_part(key, value.to_s, "text/plain")
    end

    def write_string(key : String, value : String) : Nil
      write_part(key, value, "text/plain")
    end

    def write_object(key : String, value : Serialize) : Nil
      nested = JsonSerializer.new(IO::Memory.new)
      nested.serialize(value)
      nested.to_io
      nested_io = nested.output
      if nested_io.is_a?(IO::Memory)
        write_part(key, nested_io.to_s, "application/json")
      end
    end

    def write_string_array(key : String, values : Array(String)) : Nil
      values.each { |v| write_part(key, v, "text/plain") }
    end

    def write_i32_array(key : String, values : Array(Int32)) : Nil
      values.each { |v| write_part(key, v.to_s, "text/plain") }
    end

    def write_i64_array(key : String, values : Array(Int64)) : Nil
      values.each { |v| write_part(key, v.to_s, "text/plain") }
    end

    def write_f64_array(key : String, values : Array(Float64)) : Nil
      values.each { |v| write_part(key, v.to_s, "text/plain") }
    end

    def write_object_array(key : String, values : Array(Serialize)) : Nil
      values.each do |v|
        nested = JsonSerializer.new(IO::Memory.new)
        nested.serialize(v)
        nested.to_io
        nested_io = nested.output
        if nested_io.is_a?(IO::Memory)
          write_part(key, nested_io.to_s, "application/json")
        end
      end
    end

    private def write_part(name : String, body : String, content_type : String) : Nil
      @io << "--" << @boundary << "\r\n"
      @io << "Content-Disposition: form-data; name=\"" << name << "\"\r\n"
      @io << "Content-Type: " << content_type << "\r\n"
      @io << "\r\n"
      @io << body << "\r\n"
    end

    private def finalize : Nil
      @io << "--" << @boundary << "--\r\n"
    end

    def to_io : Nil
      finalize
      @io.rewind
    end

    def to_bytes : Bytes
      finalize
      @io.to_slice
    end

    def boundary : String
      @boundary
    end

    def output : IO
      finalize
      @io.rewind
      @io
    end
  end
end

require "./json_serializer"
