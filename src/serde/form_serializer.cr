require "./serialize"

module Serde
  class FormSerializer
    include Serializer

    @io : IO::Memory

    def initialize(@io : IO::Memory = IO::Memory.new)
    end

    private def write_pair(key : String, value : String) : Nil
      if @io.size > 0
        @io << "&"
      end
      @io << URI.encode_path(key) << "=" << URI.encode_path(value)
    end

    def write_null(key : String) : Nil
      write_pair(key, "")
    end

    def write_bool(key : String, value : Bool) : Nil
      write_pair(key, value.to_s)
    end

    def write_i32(key : String, value : Int32) : Nil
      write_pair(key, value.to_s)
    end

    def write_i64(key : String, value : Int64) : Nil
      write_pair(key, value.to_s)
    end

    def write_f64(key : String, value : Float64) : Nil
      write_pair(key, value.to_s)
    end

    def write_string(key : String, value : String) : Nil
      write_pair(key, value)
    end

    def write_object(key : String, value : Serialize) : Nil
      nested = FormSerializer.new(IO::Memory.new)
      value.serialize(nested)
      nested.to_io
      nested_io = nested.output
      if nested_io.is_a?(IO::Memory)
        str = nested_io.to_s
        str.split('&').each do |pair|
          parts = pair.split('=', 2)
          if parts.size == 2
            write_pair("#{key}[#{parts[0]}]", parts[1])
          end
        end
      else
        write_pair(key, "")
      end
    end

    def write_string_array(key : String, values : Array(String)) : Nil
      values.each do |v|
        write_pair(key, v)
      end
    end

    def write_i32_array(key : String, values : Array(Int32)) : Nil
      values.each { |v| write_pair(key, v.to_s) }
    end

    def write_i64_array(key : String, values : Array(Int64)) : Nil
      values.each { |v| write_pair(key, v.to_s) }
    end

    def write_f64_array(key : String, values : Array(Float64)) : Nil
      values.each { |v| write_pair(key, v.to_s) }
    end

    def write_object_array(key : String, values : Array(Serialize)) : Nil
      values.each_with_index do |v, i|
        nested = FormSerializer.new(IO::Memory.new)
        v.serialize(nested)
        nested.to_io
        nested_io = nested.output
        if nested_io.is_a?(IO::Memory)
          str = nested_io.to_s
          str.split('&').each do |pair|
            parts = pair.split('=', 2)
            if parts.size == 2
              write_pair("#{key}[#{i}][#{parts[0]}]", parts[1])
            end
          end
        end
      end
    end

    def to_io : Nil
      @io.rewind
    end

    def to_bytes : Bytes
      @io.to_slice
    end

    def output : IO
      @io.rewind
      @io
    end
  end
end
