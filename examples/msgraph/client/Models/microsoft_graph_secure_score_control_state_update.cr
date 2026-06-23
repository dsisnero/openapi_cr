require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecureScoreControlStateUpdate
  include Serde::Auto

  @[JSON::Field(key: "assignedTo")]
  property assigned_to : String?
  property comment : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property state : String?
  @[JSON::Field(key: "updatedBy")]
  property updated_by : String?
  @[JSON::Field(key: "updatedDateTime")]
  property updated_date_time : String?
end
