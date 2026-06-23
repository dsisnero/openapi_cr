require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityDataSource < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "holdStatus")]
  property hold_status : DataSourceHoldStatus?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
