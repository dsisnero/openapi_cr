require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessTemplate < Entity
  include Serde::Auto

  property description : String?
  property details : ConditionalAccessPolicyDetail?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property scenarios : TemplateScenarios?
end
