require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTemporaryAccessPassAuthenticationMethodConfiguration < AuthenticationMethodConfiguration
  include Serde::Auto

  @[JSON::Field(key: "defaultLength")]
  property default_length : Int32?
  @[JSON::Field(key: "defaultLifetimeInMinutes")]
  property default_lifetime_in_minutes : Int32?
  @[JSON::Field(key: "includeTargets")]
  property include_targets : Array(JSON::Any)?
  @[JSON::Field(key: "isUsableOnce")]
  property is_usable_once : Bool?
  @[JSON::Field(key: "maximumLifetimeInMinutes")]
  property maximum_lifetime_in_minutes : Int32?
  @[JSON::Field(key: "minimumLifetimeInMinutes")]
  property minimum_lifetime_in_minutes : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
