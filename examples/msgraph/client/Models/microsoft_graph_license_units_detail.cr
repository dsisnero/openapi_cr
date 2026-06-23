require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLicenseUnitsDetail
  include Serde::Auto

  property enabled : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property suspended : Int32?
  property warning : Int32?
end
