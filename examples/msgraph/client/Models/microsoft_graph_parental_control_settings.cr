require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphParentalControlSettings
  include Serde::Auto

  @[JSON::Field(key: "countriesBlockedForMinors")]
  property countries_blocked_for_minors : Array(String)?
  @[JSON::Field(key: "legalAgeGroupRule")]
  property legal_age_group_rule : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
