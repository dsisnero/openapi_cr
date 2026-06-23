require "json"
require "../../serde"

class String
  def self.deserialize(d : Serde::Deserializer) : self
    d.read_string
  end
end

struct Int32
  def self.deserialize(d : Serde::Deserializer) : self
    d.read_i32
  end
end

struct Int64
  def self.deserialize(d : Serde::Deserializer) : self
    d.read_i64
  end
end

struct Float64
  def self.deserialize(d : Serde::Deserializer) : self
    d.read_f64
  end
end

struct Bool
  def self.deserialize(d : Serde::Deserializer) : self
    d.read_bool
  end
end

struct JSON::Any
  def self.deserialize(d : Serde::Deserializer) : self
    JSON.parse(%({}))
  end
end
