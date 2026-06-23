require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChoiceColumn
  include Serde::Auto

  @[JSON::Field(key: "allowTextEntry")]
  property allow_text_entry : Bool?
  property choices : Array(String)?
  @[JSON::Field(key: "displayAs")]
  property display_as : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
