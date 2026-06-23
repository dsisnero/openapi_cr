require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphVerifiedPublisher
  include Serde::Auto

  @[JSON::Field(key: "addedDateTime")]
  property added_date_time : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "verifiedPublisherId")]
  property verified_publisher_id : String?
end
