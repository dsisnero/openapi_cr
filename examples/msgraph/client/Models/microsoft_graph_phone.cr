require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPhone
  include Serde::Auto

  property language : String?
  property number : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property region : String?
  property type : PhoneType?
end
