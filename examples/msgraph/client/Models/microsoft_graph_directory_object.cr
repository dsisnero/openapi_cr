require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDirectoryObject < Entity
  include Serde::Auto

  @[JSON::Field(key: "deletedDateTime")]
  property deleted_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
