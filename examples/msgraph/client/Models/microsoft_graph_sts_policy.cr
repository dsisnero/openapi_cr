require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphStsPolicy < PolicyBase
  include Serde::Auto

  @[JSON::Field(key: "appliesTo")]
  property applies_to : Array(JSON::Any)?
  property definition : Array(String)?
  @[JSON::Field(key: "isOrganizationDefault")]
  property is_organization_default : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
