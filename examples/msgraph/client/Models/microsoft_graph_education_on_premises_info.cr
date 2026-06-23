require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationOnPremisesInfo
  include Serde::Auto

  @[JSON::Field(key: "immutableId")]
  property immutable_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
