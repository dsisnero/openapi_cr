require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharingDetail
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sharedBy")]
  property shared_by : InsightIdentity?
  @[JSON::Field(key: "sharedDateTime")]
  property shared_date_time : String?
  @[JSON::Field(key: "sharingReference")]
  property sharing_reference : ResourceReference?
  @[JSON::Field(key: "sharingSubject")]
  property sharing_subject : String?
  @[JSON::Field(key: "sharingType")]
  property sharing_type : String?
end
