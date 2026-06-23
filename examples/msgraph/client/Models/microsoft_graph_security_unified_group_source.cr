require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityUnifiedGroupSource < DataSource
  include Serde::Auto

  property group : Group?
  @[JSON::Field(key: "includedSources")]
  property included_sources : SourceType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
