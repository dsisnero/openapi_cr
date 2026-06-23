require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewHistoryInstance < Entity
  include Serde::Auto

  @[JSON::Field(key: "downloadUri")]
  property download_uri : String?
  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  @[JSON::Field(key: "fulfilledDateTime")]
  property fulfilled_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "reviewHistoryPeriodEndDateTime")]
  property review_history_period_end_date_time : String?
  @[JSON::Field(key: "reviewHistoryPeriodStartDateTime")]
  property review_history_period_start_date_time : String?
  @[JSON::Field(key: "runDateTime")]
  property run_date_time : String?
  property status : AccessReviewHistoryStatus?
end
