require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnenoteEntitySchemaObjectModel < OnenoteEntityBaseModel
  include Serde::Auto

  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
