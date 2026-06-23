require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceManagementReports < Entity
  include Serde::Auto

  @[JSON::Field(key: "exportJobs")]
  property export_jobs : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
