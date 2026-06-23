require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSiteCollection
  include Serde::Auto

  @[JSON::Field(key: "dataLocationCode")]
  property data_location_code : String?
  property hostname : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property root : Root?
end
