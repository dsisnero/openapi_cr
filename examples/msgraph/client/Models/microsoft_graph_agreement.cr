require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAgreement < Entity
  include Serde::Auto

  property acceptances : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property file : AgreementFile?
  property files : Array(JSON::Any)?
  @[JSON::Field(key: "isPerDeviceAcceptanceRequired")]
  property is_per_device_acceptance_required : Bool?
  @[JSON::Field(key: "isViewingBeforeAcceptanceRequired")]
  property is_viewing_before_acceptance_required : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "termsExpiration")]
  property terms_expiration : TermsExpiration?
  @[JSON::Field(key: "userReacceptRequiredFrequency")]
  property user_reaccept_required_frequency : String?
end
