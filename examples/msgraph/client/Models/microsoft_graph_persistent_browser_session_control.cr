require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPersistentBrowserSessionControl < ConditionalAccessSessionControl
  include Serde::Auto

  property mode : PersistentBrowserSessionMode?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
