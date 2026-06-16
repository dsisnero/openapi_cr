require "./deserialize"

module Serde
  class MultipartDeserializer
    include Deserializer

    @parts : Hash(String, String)

    def initialize(string_or_io : String | IO, boundary : String? = nil)
      body = case string_or_io
             when String
               string_or_io
             when IO
               string_or_io.gets_to_end
             else
               ""
             end
      @parts = parse_multipart(body, boundary)
    end

    private def parse_multipart(body : String, boundary : String?) : Hash(String, String)
      hash = {} of String => String
      return hash if body.empty?

      delim = boundary ? "--#{boundary}" : body.lines.first?.try(&.strip) || ""

      body.split(delim).each do |part|
        part = part.strip
        next if part.empty? || part == "--"
        next if part.ends_with?("--")

        header_end = part.index("\r\n\r\n") || part.index("\n\n")
        next unless header_end

        headers = part[0...header_end]
        content = part[(header_end + (part[header_end, 4]? == "\r\n\r\n" ? 4 : 2))..].strip

        name = nil
        headers.lines.each do |line|
          if line =~ /Content-Disposition:.*name="([^"]+)"/
            name = $1
          end
        end

        if name
          hash[name] = content
        end
      end

      hash
    end

    def self.from_parts(parts : Hash(String, String)) : self
      deser = allocate
      deser.initialize_from_parts(parts)
      deser
    end

    protected def initialize_from_parts(@parts : Hash(String, String)) : Nil
    end

    def read_object(& : String -> _) : Nil
      @parts.each_key { |key| yield key }
    end

    def read_string : String
      @parts.values.first? || ""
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
      @parts.values
    end

    def read_array(&) : Nil
    end

    def skip : Nil
    end

    def read_field(key : String) : Deserializer
      sub_parts = @parts.select { |k, _| k == key || k.starts_with?("#{key}[") }
      MultipartDeserializer.from_parts(sub_parts)
    end

    def has_field(key : String) : Bool
      @parts.has_key?(key) || @parts.keys.any? { |k| k.starts_with?("#{key}[") }
    end

    def field_names : Array(String)
      names = Set(String).new
      @parts.each_key do |k|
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
