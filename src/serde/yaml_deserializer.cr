require "./deserialize"
require "yaml"

module Serde
  class YamlDeserializer
    include Deserializer

    @data : YAML::Any

    def initialize(string_or_io : String | IO)
      @data = YAML.parse(string_or_io).not_nil!
    end

    def self.from_any(data : YAML::Any) : self
      deser = allocate
      deser.initialize_from_any(data)
      deser
    end

    protected def initialize_from_any(@data : YAML::Any) : Nil
    end

    def read_object(& : String -> _) : Nil
      @data.as_h.each_key { |key| yield key }
    end

    def read_string : String
      @data.as_s
    end

    def read_bool : Bool
      @data.as_bool
    end

    def read_i32 : Int32
      @data.as_i.to_i32
    end

    def read_i64 : Int64
      @data.as_i64
    end

    def read_f64 : Float64
      @data.as_f
    end

    def read_null : Nil
      nil
    end

    def read_string_array : Array(String)
      @data.as_a.map(&.as_s)
    end

    def read_array(&) : Nil
      @data.as_a.each do |elem|
        yield YamlDeserializer.from_any(elem)
      end
    end

    def skip : Nil
    end

    def read_field(key : String) : Deserializer
      YamlDeserializer.from_any(@data[key])
    end

    def has_field(key : String) : Bool
      @data.as_h?.try(&.has_key?(key)) || false
    end

    def field_names : Array(String)
      @data.as_h?.try(&.keys) || [] of String
    end
  end
end
