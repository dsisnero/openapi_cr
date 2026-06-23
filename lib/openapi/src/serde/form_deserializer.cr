require "./deserialize"

module Serde
  class FormDeserializer
    include Deserializer

    @pairs : Hash(String, String)

    def initialize(string_or_io : String | IO)
      body = case string_or_io
             when String
               string_or_io
             when IO
               string_or_io.gets_to_end
             else
               ""
             end
      @pairs = parse_form(body)
    end

    private def parse_form(body : String) : Hash(String, String)
      hash = {} of String => String
      body.split('&').each do |pair|
        parts = pair.split('=', 2)
        if parts.size == 2
          hash[URI.decode(parts[0])] = URI.decode(parts[1])
        elsif parts.size == 1 && !parts[0].empty?
          hash[URI.decode(parts[0])] = ""
        end
      end
      hash
    end

    def self.from_pairs(pairs : Hash(String, String)) : self
      deser = allocate
      deser.initialize_from_pairs(pairs)
      deser
    end

    protected def initialize_from_pairs(@pairs : Hash(String, String)) : Nil
    end

    def read_object(& : String -> _) : Nil
      @pairs.each_key { |key| yield key }
    end

    def read_string : String
      @pairs.values.first? || ""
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
      @pairs.values
    end

    def read_array(&) : Nil
    end

    def skip : Nil
    end

    def read_field(key : String) : Deserializer
      sub_pairs = {} of String => String
      @pairs.each do |k, v|
        if k == key
          sub_pairs[k] = v
        elsif k.starts_with?("#{key}[") && k.ends_with?(']')
          inner = k[key.size + 1..-2]
          sub_pairs[inner] = v
        end
      end
      FormDeserializer.from_pairs(sub_pairs)
    end

    def has_field(key : String) : Bool
      @pairs.has_key?(key) || @pairs.keys.any? { |k| k.starts_with?("#{key}[") }
    end

    def field_names : Array(String)
      names = Set(String).new
      @pairs.each_key do |k|
        if k.includes?('[')
          names << k.split('[').first
        else
          names << k
        end
      end
      names.to_a
    end
  end
end
