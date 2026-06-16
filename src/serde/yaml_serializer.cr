require "./serialize"

class Serde::YamlSerializer
  include Serde::Serializer

  @io : IO::Memory
  @indent : Int32

  def initialize(io : IO? = nil)
    @io = (io || IO::Memory.new).as(IO::Memory)
    @indent = 0
  end

  protected def initialize(@io : IO::Memory, @indent : Int32)
  end

  def write_string(key : String, value : String) : Nil
    indent_line("#{key}: #{value}")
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
    indent_line("#{key}:")
    @indent += 2
    nested = YamlSerializer.new(@io, @indent)
    value.serialize(nested)
    @indent -= 2
  end

  def write_string_array(key : String, values : Array(String)) : Nil
    indent_line("#{key}:")
    values.each { |v| indent_line("  - #{v}") }
  end

  def write_i32_array(key : String, values : Array(Int32)) : Nil
    indent_line("#{key}:")
    values.each { |v| indent_line("  - #{v}") }
  end

  def write_i64_array(key : String, values : Array(Int64)) : Nil
    indent_line("#{key}:")
    values.each { |v| indent_line("  - #{v}") }
  end

  def write_f64_array(key : String, values : Array(Float64)) : Nil
    indent_line("#{key}:")
    values.each { |v| indent_line("  - #{v}") }
  end

  def write_object_array(key : String, values : Array(Serialize)) : Nil
    indent_line("#{key}:")
    values.each do |v|
      indent_line("  - ")
      @indent += 4
      nested = YamlSerializer.new(@io, @indent)
      v.serialize(nested)
      @indent -= 4
    end
  end

  def to_io : Nil
    @io.flush
  end

  def to_bytes : Bytes
    @io.to_slice
  end

  private def indent_line(line : String) : Nil
    @io << (" " * @indent) if @indent > 0
    @io << line << '\n'
  end
end
