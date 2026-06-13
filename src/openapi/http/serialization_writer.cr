module Openapi
  module Http
    module SerializationWriterFactory
      abstract def get_serialization_writer(content_type : String) : SerializationWriter
    end

    module SerializationWriter
      abstract def write_string_value(key : String, value : String?)
      abstract def write_bool_value(key : String, value : Bool?)
      abstract def write_int32_value(key : String, value : Int32?)
      abstract def write_int64_value(key : String, value : Int64?)
      abstract def write_float32_value(key : String, value : Float32?)
      abstract def write_float64_value(key : String, value : Float64?)
      abstract def write_uuid_value(key : String, value : UUID?)
      abstract def write_time_value(key : String, value : Time?)
      abstract def write_date_only_value(key : String, value : Time?)
      abstract def write_time_only_value(key : String, value : Time::Span?)
      abstract def write_duration_value(key : String, value : Time::Span?)
      abstract def write_byte_array_value(key : String, value : Bytes?)
      abstract def write_object_value(key : String, value : Parsable?)
      abstract def write_collection_of_object_values(key : String, values : Array(Parsable))
      abstract def write_collection_of_primitive_values(key : String, values : Array(::Union(String | Int32 | Int64 | Float32 | Float64 | Bool)))
      abstract def write_any_value(key : String, value : JSON::Any?)
      abstract def content : Bytes
      abstract def close
    end
  end
end
