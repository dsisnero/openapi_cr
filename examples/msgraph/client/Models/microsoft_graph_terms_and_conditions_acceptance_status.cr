require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermsAndConditionsAcceptanceStatus < Entity
  include Serde::Auto

  @[JSON::Field(key: "acceptedDateTime")]
  property accepted_date_time : String?
  @[JSON::Field(key: "acceptedVersion")]
  property accepted_version : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "termsAndConditions")]
  property terms_and_conditions : TermsAndConditions?
  @[JSON::Field(key: "userDisplayName")]
  property user_display_name : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
