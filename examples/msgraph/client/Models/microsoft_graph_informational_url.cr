require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphInformationalUrl
  include Serde::Auto

  @[JSON::Field(key: "logoUrl")]
  property logo_url : String?
  @[JSON::Field(key: "marketingUrl")]
  property marketing_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "privacyStatementUrl")]
  property privacy_statement_url : String?
  @[JSON::Field(key: "supportUrl")]
  property support_url : String?
  @[JSON::Field(key: "termsOfServiceUrl")]
  property terms_of_service_url : String?
end
