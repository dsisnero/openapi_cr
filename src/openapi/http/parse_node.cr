require "uuid"

module OpenApi
  module Http
    module ParseNodeFactory
      abstract def get_parse_node(content_type : String, content : Bytes) : ParseNode
    end

    module ParseNode
      abstract def get_string_value : String?
      abstract def get_bool_value : Bool?
      abstract def get_int32_value : Int32?
      abstract def get_int64_value : Int64?
      abstract def get_float32_value : Float32?
      abstract def get_float64_value : Float64?
      abstract def get_uuid_value : UUID?
      abstract def get_time_value : Time?
      abstract def get_date_only_value : Time?
      abstract def get_time_only_value : Time::Span?
      abstract def get_duration_value : Time::Span?
      abstract def get_byte_array_value : Bytes?
      abstract def get_object_value(type : Parsable.class) : Parsable
      abstract def get_collection_of_object_values(type : Parsable.class) : Array(Parsable)
      abstract def get_collection_of_primitive_values(primitive_type : String) : Array(::Union(String | Int32 | Int64 | Float32 | Float64 | Bool))
      abstract def get_child_node(key : String) : ParseNode
    end

    class ParseNodeFactoryRegistry
      include ParseNodeFactory

      @factories : Hash(String, ParseNodeFactory)

      def initialize
        @factories = {} of String => ParseNodeFactory
      end

      def register(content_type : String, factory : ParseNodeFactory) : Nil
        @factories[content_type] = factory
      end

      def get_parse_node(content_type : String, content : Bytes) : ParseNode
        factory = @factories[content_type]?
        unless factory
          raise ArgumentError.new("No parse node factory registered for content type: #{content_type}")
        end
        factory.get_parse_node(content_type, content)
      end
    end
  end
end
