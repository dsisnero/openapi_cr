require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphInternalDomainFederation < SamlOrWsFedProvider
  include Serde::Auto

  @[JSON::Field(key: "activeSignInUri")]
  property active_sign_in_uri : String?
  @[JSON::Field(key: "federatedIdpMfaBehavior")]
  property federated_idp_mfa_behavior : FederatedIdpMfaBehavior?
  @[JSON::Field(key: "isSignedAuthenticationRequestRequired")]
  property is_signed_authentication_request_required : Bool?
  @[JSON::Field(key: "nextSigningCertificate")]
  property next_signing_certificate : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "promptLoginBehavior")]
  property prompt_login_behavior : PromptLoginBehavior?
  @[JSON::Field(key: "signOutUri")]
  property sign_out_uri : String?
  @[JSON::Field(key: "signingCertificateUpdateStatus")]
  property signing_certificate_update_status : SigningCertificateUpdateStatus?
end
