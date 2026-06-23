require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityUserSource < DataSource
  include Serde::Auto

  property email : String?
  @[JSON::Field(key: "includedSources")]
  property included_sources : SourceType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "siteWebUrl")]
  property site_web_url : String?
end
