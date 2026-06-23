require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRoomList < Place
  include Serde::Auto

  @[JSON::Field(key: "emailAddress")]
  property email_address : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property rooms : Array(JSON::Any)?
end
