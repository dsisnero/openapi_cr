require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrivacyProfile
  include Serde::Auto

  @[JSON::Field(key: "contactEmail")]
  property contact_email : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "statementUrl")]
  property statement_url : String?
end
