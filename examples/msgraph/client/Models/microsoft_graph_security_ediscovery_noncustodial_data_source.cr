require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityEdiscoveryNoncustodialDataSource < DataSourceContainer
  include Serde::Auto

  @[JSON::Field(key: "dataSource")]
  property data_source : DataSource?
  @[JSON::Field(key: "lastIndexOperation")]
  property last_index_operation : EdiscoveryIndexOperation?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
