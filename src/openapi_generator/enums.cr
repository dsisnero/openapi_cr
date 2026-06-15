require "json"

module OpenApiGenerator
  module OpenAPI
    @[Flags]
    enum JsonSchemaType : UInt16
      None    = 0
      Array   = 1 << 0
      Object  = 1 << 1
      String  = 1 << 2
      Number  = 1 << 3
      Integer = 1 << 4
      Boolean = 1 << 5
      Null    = 1 << 6
    end

    enum ParameterLocation
      Query
      Header
      Path
      Cookie
    end

    struct OpenApiExternalDocs
      include JSON::Serializable

      property url : String = ""
      property description : String = ""
    end

    struct OpenApiServer
      include JSON::Serializable

      property url : String = ""
      property description : String = ""
    end

    struct OpenApiDiscriminator
      include JSON::Serializable

      @[JSON::Field(key: "propertyName")]
      property property_name : String = ""
      property mapping : Hash(String, String) = {} of String => String
    end

    struct OpenApiReference
      include JSON::Serializable

      @[JSON::Field(key: "$ref")]
      property ref : String = ""
    end
  end
end
