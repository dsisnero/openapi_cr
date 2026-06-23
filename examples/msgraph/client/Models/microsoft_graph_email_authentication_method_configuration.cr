require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEmailAuthenticationMethodConfiguration < AuthenticationMethodConfiguration
  include Serde::Auto

  @[JSON::Field(key: "allowExternalIdToUseEmailOtp")]
  property allow_external_id_to_use_email_otp : ExternalEmailOtpState?
  @[JSON::Field(key: "includeTargets")]
  property include_targets : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
