require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphListItemVersion < BaseItemVersion
  include Serde::Auto

  property fields : FieldValueSet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
