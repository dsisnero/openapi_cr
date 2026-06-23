require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityAlertComment
  include Serde::Auto

  property comment : String?
  @[JSON::Field(key: "createdByDisplayName")]
  property created_by_display_name : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
