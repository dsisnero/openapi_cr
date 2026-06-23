require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCalculatedColumn
  include Serde::Auto

  property format : String?
  property formula : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "outputType")]
  property output_type : String?
end
