require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTelecomExpenseManagementPartner < Entity
  include Serde::Auto

  @[JSON::Field(key: "appAuthorized")]
  property app_authorized : Bool?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property enabled : Bool?
  @[JSON::Field(key: "lastConnectionDateTime")]
  property last_connection_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property url : String?
end
