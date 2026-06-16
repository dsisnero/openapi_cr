require "./serialize"
require "yaml"

module Serde
  class YamlSerializer
    include Serializer

    @yaml : YAML::Builder
    @io : IO::Memory?

    def initialize(@io : IO::Memory? = nil)
      @yaml = YAML::Builder.new(@io || IO::Memory.new)
    end

    def write_null(key : String) : Nil
      @yaml.scalar(key)
      @yaml.scalar(nil)
    end

    def write_bool(key : String, value : Bool) : Nil
      @yaml.scalar(key)
      @yaml.scalar(value)
    end

    def write_i32(key : String, value : Int32) : Nil
      @yaml.scalar(key)
      @yaml.scalar(value)
    end

    def write_i64(key : String, value : Int64) : Nil
      @yaml.scalar(key)
      @yaml.scalar(value)
    end

    def write_f64(key : String, value : Float64) : Nil
      @yaml.scalar(key)
      @yaml.scalar(value)
    end

    def write_string(key : String, value : String) : Nil
      @yaml.scalar(key)
      @yaml.scalar(value)
    end

    def write_object(key : String, value : Serialize) : Nil
      @yaml.scalar(key)
      @yaml.start_mapping
      value.serialize(self)
      @yaml.end_mapping
    end

    def write_string_array(key : String, values : Array(String)) : Nil
      @yaml.scalar(key)
      @yaml.start_sequence
      values.each { |v| @yaml.scalar(v) }
      @yaml.end_sequence
    end

    def write_i32_array(key : String, values : Array(Int32)) : Nil
      @yaml.scalar(key)
      @yaml.start_sequence
      values.each { |v| @yaml.scalar(v) }
      @yaml.end_sequence
    end

    def write_i64_array(key : String, values : Array(Int64)) : Nil
      @yaml.scalar(key)
      @yaml.start_sequence
      values.each { |v| @yaml.scalar(v) }
      @yaml.end_sequence
    end

    def write_f64_array(key : String, values : Array(Float64)) : Nil
      @yaml.scalar(key)
      @yaml.start_sequence
      values.each { |v| @yaml.scalar(v) }
      @yaml.end_sequence
    end

    def write_object_array(key : String, values : Array(Serialize)) : Nil
      @yaml.scalar(key)
      @yaml.start_sequence
      values.each do |v|
        @yaml.start_mapping
        v.serialize(self)
        @yaml.end_mapping
      end
      @yaml.end_sequence
    end

    def to_io : Nil
      @yaml.flush
    end

    def to_bytes : Bytes
      @yaml.flush
      io = @yaml.out
      case io
      when IO::Memory
        io.to_slice
      else
        Bytes.empty
      end
    end

    def output : IO
      @yaml.flush
      @yaml.out
    end
  end
end
