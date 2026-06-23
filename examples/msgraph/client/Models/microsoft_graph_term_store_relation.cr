require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermStoreRelation < Entity
  include Serde::Auto

  @[JSON::Field(key: "fromTerm")]
  property from_term : Term?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property relationship : RelationType?
  property set : Set?
  @[JSON::Field(key: "toTerm")]
  property to_term : Term?
end
