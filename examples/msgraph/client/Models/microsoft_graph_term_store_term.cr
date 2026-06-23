require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermStoreTerm < Entity
  include Serde::Auto

  property children : Array(JSON::Any)?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property descriptions : LocalizedDescription?
  property labels : LocalizedLabel?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property properties : KeyValue?
  property relations : Array(JSON::Any)?
  property set : Set?
end
