require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRecordOperation < CommsOperation
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recordingAccessToken")]
  property recording_access_token : String?
  @[JSON::Field(key: "recordingLocation")]
  property recording_location : String?
end
