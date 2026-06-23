require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAssignedLabel
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "labelId")]
  property label_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
