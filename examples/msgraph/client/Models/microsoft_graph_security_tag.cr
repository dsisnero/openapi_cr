require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityTag < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
