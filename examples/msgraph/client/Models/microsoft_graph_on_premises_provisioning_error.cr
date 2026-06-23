require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnPremisesProvisioningError
  include Serde::Auto

  property category : String?
  @[JSON::Field(key: "occurredDateTime")]
  property occurred_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "propertyCausingError")]
  property property_causing_error : String?
  property value : String?
end
