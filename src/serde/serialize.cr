module Serde
  module Serialize
    abstract def serialize(s : Serializer) : Nil
  end

  module Serializer
    abstract def write_null(key : String) : Nil
    abstract def write_bool(key : String, value : Bool) : Nil
    abstract def write_i32(key : String, value : Int32) : Nil
    abstract def write_i64(key : String, value : Int64) : Nil
    abstract def write_f64(key : String, value : Float64) : Nil
    abstract def write_string(key : String, value : String) : Nil
    abstract def write_object(key : String, value : Serialize) : Nil
    abstract def write_string_array(key : String, values : Array(String)) : Nil
    abstract def write_i32_array(key : String, values : Array(Int32)) : Nil
    abstract def write_i64_array(key : String, values : Array(Int64)) : Nil
    abstract def write_f64_array(key : String, values : Array(Float64)) : Nil
    abstract def write_object_array(key : String, values : Array(Serialize)) : Nil
    abstract def to_io : Nil
    abstract def to_bytes : Bytes
  end
end
