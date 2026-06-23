require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCommsNotification
  include Serde::Auto

  @[JSON::Field(key: "changeType")]
  property change_type : ChangeType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resourceUrl")]
  property resource_url : String?
end
