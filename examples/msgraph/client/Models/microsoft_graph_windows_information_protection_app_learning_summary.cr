require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsInformationProtectionAppLearningSummary < Entity
  include Serde::Auto

  @[JSON::Field(key: "applicationName")]
  property application_name : String?
  @[JSON::Field(key: "applicationType")]
  property application_type : ApplicationType?
  @[JSON::Field(key: "deviceCount")]
  property device_count : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
