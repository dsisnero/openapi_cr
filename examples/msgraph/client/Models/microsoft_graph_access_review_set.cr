require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewSet < Entity
  include Serde::Auto

  property definitions : Array(JSON::Any)?
  @[JSON::Field(key: "historyDefinitions")]
  property history_definitions : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
