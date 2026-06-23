require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedMobileApp < Entity
  include Serde::Auto

  @[JSON::Field(key: "mobileAppIdentifier")]
  property mobile_app_identifier : MobileAppIdentifier?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property version : String?
end
