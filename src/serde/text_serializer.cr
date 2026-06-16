require "./serialize"

module Serde
  class TextSerializer
    include Serializer

    @io : IO::Memory

    def initialize(@io : IO::Memory = IO::Memory.new)
    end

    private def write_line(key : String, value : String) : Nil
      @io << key << ": " << value << "\n"
    end

    def write_null(key : String) : Nil
      write_line(key, "null")
    end

    def write_bool(key : String, value : Bool) : Nil
      write_line(key, value.to_s)
    end

    def write_i32(key : String, value : Int32) : Nil
      write_line(key, value.to_s)
    end

    def write_i64(key : String, value : Int64) : Nil
      write_line(key, value.to_s)
    end

    def write_f64(key : String, value : Float64) : Nil
      write_line(key, value.to_s)
    end

    def write_string(key : String, value : String) : Nil
      write_line(key, value)
    end

    def write_object(key : String, value : Serialize) : Nil
      @io << key << ":\n"
      value.serialize(self)
    end

    def write_string_array(key : String, values : Array(String)) : Nil
      @io << key << ": [" << values.join(", ") << "]\n"
    end

    def write_i32_array(key : String, values : Array(Int32)) : Nil
      @io << key << ": [" << values.join(", ") << "]\n"
    end

    def write_i64_array(key : String, values : Array(Int64)) : Nil
      @io << key << ": [" << values.join(", ") << "]\n"
    end

    def write_f64_array(key : String, values : Array(Float64)) : Nil
      @io << key << ": [" << values.join(", ") << "]\n"
    end

    def write_object_array(key : String, values : Array(Serialize)) : Nil
      @io << key << ":\n"
      values.each { |v| v.serialize(self) }
    end

    def to_io : Nil
      @io.rewind
    end

    def to_bytes : Bytes
      @io.to_slice
    end
  end
end
