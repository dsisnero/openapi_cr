require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityEdiscoverySearch < Search
  include Serde::Auto

  @[JSON::Field(key: "addToReviewSetOperation")]
  property add_to_review_set_operation : EdiscoveryAddToReviewSetOperation?
  @[JSON::Field(key: "additionalSources")]
  property additional_sources : Array(JSON::Any)?
  @[JSON::Field(key: "custodianSources")]
  property custodian_sources : Array(JSON::Any)?
  @[JSON::Field(key: "dataSourceScopes")]
  property data_source_scopes : DataSourceScopes?
  @[JSON::Field(key: "lastEstimateStatisticsOperation")]
  property last_estimate_statistics_operation : EdiscoveryEstimateOperation?
  @[JSON::Field(key: "noncustodialSources")]
  property noncustodial_sources : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
