require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAppConsentRequest < Entity
  include Serde::Auto

  @[JSON::Field(key: "appDisplayName")]
  property app_display_name : String?
  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "pendingScopes")]
  property pending_scopes : AppConsentRequestScope?
  @[JSON::Field(key: "userConsentRequests")]
  property user_consent_requests : Array(JSON::Any)?
end
