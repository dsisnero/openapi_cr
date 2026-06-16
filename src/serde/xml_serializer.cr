require "./serialize"
require "xml"

module Serde
  class XmlSerializer
    include Serializer

    @xml : XML::Builder
    @io : IO::Memory?

    def initialize(@io : IO::Memory? = nil, @root_name : String = "root")
      @xml = XML::Builder.new(@io || IO::Memory.new)
      @xml.start_document
    end

    private def write_element(key : String, value : String) : Nil
      @xml.element(key) { @xml.text(value) }
    end

    def write_null(key : String) : Nil
      @xml.element(key)
    end

    def write_bool(key : String, value : Bool) : Nil
      write_element(key, value.to_s)
    end

    def write_i32(key : String, value : Int32) : Nil
      write_element(key, value.to_s)
    end

    def write_i64(key : String, value : Int64) : Nil
      write_element(key, value.to_s)
    end

    def write_f64(key : String, value : Float64) : Nil
      write_element(key, value.to_s)
    end

    def write_string(key : String, value : String) : Nil
      write_element(key, value)
    end

    def write_object(key : String, value : Serialize) : Nil
      @xml.element(key) { value.serialize(self) }
    end

    def write_string_array(key : String, values : Array(String)) : Nil
      @xml.element(key) do
        values.each { |v| @xml.element("item") { @xml.text(v) } }
      end
    end

    def write_i32_array(key : String, values : Array(Int32)) : Nil
      @xml.element(key) do
        values.each { |v| @xml.element("item") { @xml.text(v.to_s) } }
      end
    end

    def write_i64_array(key : String, values : Array(Int64)) : Nil
      @xml.element(key) do
        values.each { |v| @xml.element("item") { @xml.text(v.to_s) } }
      end
    end

    def write_f64_array(key : String, values : Array(Float64)) : Nil
      @xml.element(key) do
        values.each { |v| @xml.element("item") { @xml.text(v.to_s) } }
      end
    end

    def write_object_array(key : String, values : Array(Serialize)) : Nil
      @xml.element(key) do
        values.each { |v| v.serialize(self) }
      end
    end

    def to_io : Nil
      @xml.flush
    end

    def to_bytes : Bytes
      @xml.flush
      io = @xml.document.to_s
      io.to_slice
    end

    def output : IO
      @xml.flush
      @xml.document.to_s
      io = IO::Memory.new(@xml.document.to_s)
      io
    end
  end
end
