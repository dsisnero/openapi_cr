require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDelegatedAdminServiceManagementDetail < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "serviceManagementUrl")]
  property service_management_url : String?
  @[JSON::Field(key: "serviceName")]
  property service_name : String?
end
