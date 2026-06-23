require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMobileAppInstallTimeSettings
  include Serde::Auto

  @[JSON::Field(key: "deadlineDateTime")]
  property deadline_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  @[JSON::Field(key: "useLocalTime")]
  property use_local_time : Bool?
end
