require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttachmentSession < Entity
  include Serde::Auto

  property content : Bytes?
  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  @[JSON::Field(key: "nextExpectedRanges")]
  property next_expected_ranges : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
