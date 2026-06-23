require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPermissionScope
  include Serde::Auto

  @[JSON::Field(key: "adminConsentDescription")]
  property admin_consent_description : String?
  @[JSON::Field(key: "adminConsentDisplayName")]
  property admin_consent_display_name : String?
  property id : String?
  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property origin : String?
  property type : String?
  @[JSON::Field(key: "userConsentDescription")]
  property user_consent_description : String?
  @[JSON::Field(key: "userConsentDisplayName")]
  property user_consent_display_name : String?
  property value : String?
end
