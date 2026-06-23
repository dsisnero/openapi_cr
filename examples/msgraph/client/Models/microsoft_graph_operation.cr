require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOperation < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "lastActionDateTime")]
  property last_action_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property status : OperationStatus?
end
