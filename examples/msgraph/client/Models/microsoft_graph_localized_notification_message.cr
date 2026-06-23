require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLocalizedNotificationMessage < Entity
  include Serde::Auto

  @[JSON::Field(key: "isDefault")]
  property is_default : Bool?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  property locale : String?
  @[JSON::Field(key: "messageTemplate")]
  property message_template : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property subject : String?
end
