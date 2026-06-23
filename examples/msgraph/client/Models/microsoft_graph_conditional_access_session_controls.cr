require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessSessionControls
  include Serde::Auto

  @[JSON::Field(key: "applicationEnforcedRestrictions")]
  property application_enforced_restrictions : ApplicationEnforcedRestrictionsSessionControl?
  @[JSON::Field(key: "cloudAppSecurity")]
  property cloud_app_security : CloudAppSecuritySessionControl?
  @[JSON::Field(key: "disableResilienceDefaults")]
  property disable_resilience_defaults : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "persistentBrowser")]
  property persistent_browser : PersistentBrowserSessionControl?
  @[JSON::Field(key: "signInFrequency")]
  property sign_in_frequency : SignInFrequencySessionControl?
end
