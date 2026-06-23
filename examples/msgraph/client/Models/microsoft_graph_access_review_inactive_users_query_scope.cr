require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewInactiveUsersQueryScope < AccessReviewQueryScope
  include Serde::Auto

  @[JSON::Field(key: "inactiveDuration")]
  property inactive_duration : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
