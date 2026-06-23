require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityIpEvidence < AlertEvidence
  include Serde::Auto

  @[JSON::Field(key: "countryLetterCode")]
  property country_letter_code : String?
  @[JSON::Field(key: "ipAddress")]
  property ip_address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
