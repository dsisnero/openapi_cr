require "./deserialize"
require "xml"

module Serde
  class XmlDeserializer
    include Deserializer

    @current : XML::Node?
    @root : XML::Node?

    def initialize(string_or_io : String | IO)
      doc = XML.parse(string_or_io)
      root = doc.root
      @root = root
      @current = root
    end

    def self.from_node(node : XML::Node) : self
      deser = allocate
      deser.initialize_from_node(node)
      deser
    end

    protected def initialize_from_node(node : XML::Node) : Nil
      @root = node
      @current = node
    end

    def read_object(& : String -> _) : Nil
      if node = @current
        node.children.each do |child|
          if child.element?
            yield child.name
          end
        end
      end
    end

    def read_string : String
      if node = @current
        node.content.strip
      else
        ""
      end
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
      if node = @current
        node.children.select(&.element?).map(&.content.strip)
      else
        [] of String
      end
    end

    def read_array(&) : Nil
      if parent = @current
        parent.children.each do |child|
          if child.element?
            yield XmlDeserializer.from_node(child)
          end
        end
      end
    end

    def skip : Nil
    end

    def read_field(key : String) : Deserializer
      if parent = @current
        child = parent.children.find { |c| c.element? && c.name == key }
        if child
          return XmlDeserializer.from_node(child)
        end
      end
      XmlDeserializer.new("")
    end

    def has_field(key : String) : Bool
      if parent = @current
        parent.children.any? { |c| c.element? && c.name == key }
      else
        false
      end
    end

    def field_names : Array(String)
      if node = @current
        node.children.select(&.element?).map(&.name)
      else
        [] of String
      end
    end
  end
end
