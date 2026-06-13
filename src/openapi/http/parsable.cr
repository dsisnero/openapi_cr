module Openapi
  module Http
    module Parsable
      abstract def get_field_deserializers : Hash(String, Proc(ParseNode, Nil))
      abstract def serialize(writer : SerializationWriter)
    end

    module AdditionalDataHolder
      abstract def additional_data : Hash(String, JSON::Any)
      abstract def additional_data=(value : Hash(String, JSON::Any))
    end
  end
end
