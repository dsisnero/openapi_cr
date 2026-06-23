require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintJob < Entity
  include Serde::Auto

  property configuration : PrintJobConfiguration?
  @[JSON::Field(key: "createdBy")]
  property created_by : UserIdentity?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property documents : Array(JSON::Any)?
  @[JSON::Field(key: "isFetchable")]
  property is_fetchable : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "redirectedFrom")]
  property redirected_from : String?
  @[JSON::Field(key: "redirectedTo")]
  property redirected_to : String?
  property status : PrintJobStatus?
  property tasks : Array(JSON::Any)?
end
