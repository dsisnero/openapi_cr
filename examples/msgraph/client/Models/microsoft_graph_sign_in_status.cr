require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSignInStatus
  include Serde::Auto

  @[JSON::Field(key: "additionalDetails")]
  property additional_details : String?
  @[JSON::Field(key: "errorCode")]
  property error_code : Int32?
  @[JSON::Field(key: "failureReason")]
  property failure_reason : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
