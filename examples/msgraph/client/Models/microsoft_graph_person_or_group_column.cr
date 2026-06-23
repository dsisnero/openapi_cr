require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPersonOrGroupColumn
  include Serde::Auto

  @[JSON::Field(key: "allowMultipleSelection")]
  property allow_multiple_selection : Bool?
  @[JSON::Field(key: "chooseFromType")]
  property choose_from_type : String?
  @[JSON::Field(key: "displayAs")]
  property display_as : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
