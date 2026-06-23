require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCloudCommunications < Entity
  include Serde::Auto

  @[JSON::Field(key: "callRecords")]
  property call_records : Array(JSON::Any)?
  property calls : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onlineMeetings")]
  property online_meetings : Array(JSON::Any)?
  property presences : Array(JSON::Any)?
end
