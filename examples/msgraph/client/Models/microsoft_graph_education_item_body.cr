require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationItemBody
  include Serde::Auto

  property content : String?
  @[JSON::Field(key: "contentType")]
  property content_type : BodyType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
