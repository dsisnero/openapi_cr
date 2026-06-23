require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRemoteAssistancePartner < Entity
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastConnectionDateTime")]
  property last_connection_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onboardingStatus")]
  property onboarding_status : RemoteAssistanceOnboardingStatus?
  @[JSON::Field(key: "onboardingUrl")]
  property onboarding_url : String?
end
