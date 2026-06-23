require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDriveRecipient
  include Serde::Auto

  @[JSON::Field(key: "alias")]
  property alias_escaped : String?
  property email : String?
  @[JSON::Field(key: "objectId")]
  property object_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
