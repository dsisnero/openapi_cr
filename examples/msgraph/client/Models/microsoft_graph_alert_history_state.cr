require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAlertHistoryState
  include Serde::Auto

  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "assignedTo")]
  property assigned_to : String?
  property comments : Array(String)?
  property feedback : AlertFeedback?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property status : AlertStatus?
  @[JSON::Field(key: "updatedDateTime")]
  property updated_date_time : String?
  property user : String?
end
