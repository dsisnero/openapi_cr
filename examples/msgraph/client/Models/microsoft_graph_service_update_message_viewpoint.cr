require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphServiceUpdateMessageViewpoint
  include Serde::Auto

  @[JSON::Field(key: "isArchived")]
  property is_archived : Bool?
  @[JSON::Field(key: "isFavorited")]
  property is_favorited : Bool?
  @[JSON::Field(key: "isRead")]
  property is_read : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
