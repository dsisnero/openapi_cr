require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEmployeeOrgData
  include Serde::Auto

  @[JSON::Field(key: "costCenter")]
  property cost_center : String?
  property division : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
