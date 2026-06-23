require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRequestorManager < SubjectSet
  include Serde::Auto

  @[JSON::Field(key: "managerLevel")]
  property manager_level : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
