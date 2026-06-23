require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphShift < ChangeTrackedEntity
  include Serde::Auto

  @[JSON::Field(key: "draftShift")]
  property draft_shift : ShiftItem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "schedulingGroupId")]
  property scheduling_group_id : String?
  @[JSON::Field(key: "sharedShift")]
  property shared_shift : ShiftItem?
  @[JSON::Field(key: "userId")]
  property user_id : String?
end
