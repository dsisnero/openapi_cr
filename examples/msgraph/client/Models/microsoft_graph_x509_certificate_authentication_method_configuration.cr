require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphX509CertificateAuthenticationMethodConfiguration < AuthenticationMethodConfiguration
  include Serde::Auto

  @[JSON::Field(key: "authenticationModeConfiguration")]
  property authentication_mode_configuration : X509CertificateAuthenticationModeConfiguration?
  @[JSON::Field(key: "certificateUserBindings")]
  property certificate_user_bindings : X509CertificateUserBinding?
  @[JSON::Field(key: "includeTargets")]
  property include_targets : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
