require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityEdiscoveryReviewSet < DataSet
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property queries : Array(JSON::Any)?
end
