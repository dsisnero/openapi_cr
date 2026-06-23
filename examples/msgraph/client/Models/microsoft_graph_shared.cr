require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphShared
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property owner : IdentitySet?
  property scope : String?
  @[JSON::Field(key: "sharedBy")]
  property shared_by : IdentitySet?
  @[JSON::Field(key: "sharedDateTime")]
  property shared_date_time : String?
end
