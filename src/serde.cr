require "json"

module Serde
  annotation Field; end
  VERSION = "0.1.0"
end

require "./serde/serialize"
require "./serde/deserialize"
require "./serde/derive"
require "./serde/registry"
require "./serde/json_serializer"
require "./serde/json_deserializer"
require "./serde/xml_serializer"
require "./serde/xml_deserializer"
