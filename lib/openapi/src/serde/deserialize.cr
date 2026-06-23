module Serde
  module Deserializer
    abstract def read_object(& : String -> _) : Nil
    abstract def read_string : String
    abstract def read_bool : Bool
    abstract def read_i32 : Int32
    abstract def read_i64 : Int64
    abstract def read_f64 : Float64
    abstract def read_null : Nil
    abstract def read_string_array : Array(String)
    abstract def read_array(&) : Nil
    abstract def skip : Nil
    abstract def read_field(key : String) : Deserializer
    abstract def has_field(key : String) : Bool
    abstract def field_names : Array(String)
  end
end
