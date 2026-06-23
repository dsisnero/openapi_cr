require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphQuota
  include Serde::Auto

  property deleted : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property remaining : Int32?
  property state : String?
  @[JSON::Field(key: "storagePlanInformation")]
  property storage_plan_information : StoragePlanInformation?
  property total : Int32?
  property used : Int32?
end
