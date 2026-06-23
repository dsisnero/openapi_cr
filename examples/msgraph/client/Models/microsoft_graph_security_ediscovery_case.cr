require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityEdiscoveryCase < Case
  include Serde::Auto

  @[JSON::Field(key: "closedBy")]
  property closed_by : IdentitySet?
  @[JSON::Field(key: "closedDateTime")]
  property closed_date_time : String?
  property custodians : Array(JSON::Any)?
  @[JSON::Field(key: "externalId")]
  property external_id : String?
  @[JSON::Field(key: "noncustodialDataSources")]
  property noncustodial_data_sources : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : Array(JSON::Any)?
  @[JSON::Field(key: "reviewSets")]
  property review_sets : Array(JSON::Any)?
  property searches : Array(JSON::Any)?
  property settings : EdiscoveryCaseSettings?
  property tags : Array(JSON::Any)?
end
