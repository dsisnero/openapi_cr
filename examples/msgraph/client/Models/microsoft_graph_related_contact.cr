require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRelatedContact
  include Serde::Auto

  @[JSON::Field(key: "accessConsent")]
  property access_consent : Bool?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "emailAddress")]
  property email_address : String?
  @[JSON::Field(key: "mobilePhone")]
  property mobile_phone : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property relationship : ContactRelationship?
end
