require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDataSubject
  include Serde::Auto

  property email : String?
  @[JSON::Field(key: "firstName")]
  property first_name : String?
  @[JSON::Field(key: "lastName")]
  property last_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property residency : String?
end
