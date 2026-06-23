require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUriClickSecurityState
  include Serde::Auto

  @[JSON::Field(key: "clickAction")]
  property click_action : String?
  @[JSON::Field(key: "clickDateTime")]
  property click_date_time : String?
  property id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sourceId")]
  property source_id : String?
  @[JSON::Field(key: "uriDomain")]
  property uri_domain : String?
  property verdict : String?
end
