require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPersonType
  include Serde::Auto

  @[JSON::Field(key: "class")]
  property class_escaped : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property subclass : String?
end
