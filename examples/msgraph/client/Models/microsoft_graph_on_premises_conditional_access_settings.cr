require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnPremisesConditionalAccessSettings < Entity
  include Serde::Auto

  property enabled : Bool?
  @[JSON::Field(key: "excludedGroups")]
  property excluded_groups : Array(String)?
  @[JSON::Field(key: "includedGroups")]
  property included_groups : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "overrideDefaultRule")]
  property override_default_rule : Bool?
end
