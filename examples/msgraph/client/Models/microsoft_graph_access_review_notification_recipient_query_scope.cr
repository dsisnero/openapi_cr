require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewNotificationRecipientQueryScope < AccessReviewNotificationRecipientScope
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property query : String?
  @[JSON::Field(key: "queryRoot")]
  property query_root : String?
  @[JSON::Field(key: "queryType")]
  property query_type : String?
end
