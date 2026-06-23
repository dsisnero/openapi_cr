require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityHuntingQueryResults
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property results : HuntingRowResult?
  property schema : SinglePropertySchema?
end
