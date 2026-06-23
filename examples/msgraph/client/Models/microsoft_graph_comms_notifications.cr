require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCommsNotifications
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property value : CommsNotification?
end
