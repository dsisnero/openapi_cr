require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphResultTemplateOption
  include Serde::Auto

  @[JSON::Field(key: "enableResultTemplate")]
  property enable_result_template : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
