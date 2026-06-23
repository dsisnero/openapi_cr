require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAlertTrigger
  include Serde::Auto

  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : String?
  property value : String?
end
