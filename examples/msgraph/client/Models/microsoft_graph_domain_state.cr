require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDomainState
  include Serde::Auto

  @[JSON::Field(key: "lastActionDateTime")]
  property last_action_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operation : String?
  property status : String?
end
