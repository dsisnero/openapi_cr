require "./deserialize"
require "xml"

class Serde::XmlDeserializer
  include Serde::Deserializer

  @node : XML::Node

  def initialize(content : Bytes)
    parsed = XML.parse(String.new(content))
    @node = find_root(parsed)
  end

  def initialize(@node : XML::Node)
  end

  private def find_root(doc : XML::Node) : XML::Node
    doc.children.each do |child_node|
      return child_node if child_node.element?
    end
    doc
  end

  def read_string : String
    @node.content.try(&.strip) || ""
  end

  def read_bool : Bool
    read_string == "true"
  end

  def read_i32 : Int32
    read_string.to_i32
  end

  def read_i64 : Int64
    read_string.to_i64
  end

  def read_f64 : Float64
    read_string.to_f64
  end

  def read_null : Nil
    nil
  end

  def read_string_array : Array(String)
    @node.children.select(&.element?).map { |child| child.content.try(&.strip) || "" }
  end

  def read_object(& : String -> _) : Nil
    @node.children.each do |child_node|
      next unless child_node.element?
      yield child_node.name
    end
  end

  def read_array(&) : Nil
    @node.children.each do |child_node|
      next unless child_node.element?
      yield
    end
  end

  def skip : Nil
  end

  def read_field(key : String) : Deserializer
    child = @node.children.find { |child_node| child_node.element? && child_node.name == key }
    if child
      XmlDeserializer.new(child)
    else
      raise "field '#{key}' not found in XML"
    end
  end

  def has_field(key : String) : Bool
    @node.children.any? { |child_node| child_node.element? && child_node.name == key }
  end

  def field_names : Array(String)
    @node.children.select(&.element?).map(&.name)
  end
end
