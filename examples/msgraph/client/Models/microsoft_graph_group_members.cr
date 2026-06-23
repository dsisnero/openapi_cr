require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphGroupMembers < SubjectSet
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "groupId")]
  property group_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
