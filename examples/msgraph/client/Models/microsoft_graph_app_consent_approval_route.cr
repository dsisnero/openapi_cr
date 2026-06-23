require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAppConsentApprovalRoute < Entity
  include Serde::Auto

  @[JSON::Field(key: "appConsentRequests")]
  property app_consent_requests : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
