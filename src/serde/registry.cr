module Serde
  alias SerializerFactory = Proc(Serializer)
  alias DeserializerFactory = Proc(Bytes, Deserializer)

  class Registry
    @serializers : Hash(String, SerializerFactory)
    @deserializers : Hash(String, DeserializerFactory)

    def initialize
      @serializers = {} of String => SerializerFactory
      @deserializers = {} of String => DeserializerFactory
    end

    def register_serializer(content_type : String, factory : SerializerFactory) : Nil
      @serializers[content_type] = factory
    end

    def register_deserializer(content_type : String, factory : DeserializerFactory) : Nil
      @deserializers[content_type] = factory
    end

    def serializer_for(content_type : String) : Serializer
      f = @serializers[content_type]?
      raise ArgumentError.new("No serializer for: #{content_type}") unless f
      f.call
    end

    def deserializer_for(content_type : String, content : Bytes) : Deserializer
      f = @deserializers[content_type]?
      raise ArgumentError.new("No deserializer for: #{content_type}") unless f
      f.call(content)
    end
  end
end
