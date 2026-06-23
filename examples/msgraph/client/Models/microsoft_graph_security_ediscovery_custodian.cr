require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityEdiscoveryCustodian < DataSourceContainer
  include Serde::Auto

  @[JSON::Field(key: "acknowledgedDateTime")]
  property acknowledged_date_time : String?
  property email : String?
  @[JSON::Field(key: "lastIndexOperation")]
  property last_index_operation : EdiscoveryIndexOperation?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "siteSources")]
  property site_sources : Array(JSON::Any)?
  @[JSON::Field(key: "unifiedGroupSources")]
  property unified_group_sources : Array(JSON::Any)?
  @[JSON::Field(key: "userSources")]
  property user_sources : Array(JSON::Any)?
end
