require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphProvisioningErrorInfo
  include Serde::Auto

  @[JSON::Field(key: "additionalDetails")]
  property additional_details : String?
  @[JSON::Field(key: "errorCategory")]
  property error_category : ProvisioningStatusErrorCategory?
  @[JSON::Field(key: "errorCode")]
  property error_code : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property reason : String?
  @[JSON::Field(key: "recommendedAction")]
  property recommended_action : String?
end
