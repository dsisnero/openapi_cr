require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphResourceOperation < Entity
  include Serde::Auto

  @[JSON::Field(key: "actionName")]
  property action_name : String?
  property description : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resourceName")]
  property resource_name : String?
end
