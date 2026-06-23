require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOpenShift < ChangeTrackedEntity
  include Serde::Auto

  @[JSON::Field(key: "draftOpenShift")]
  property draft_open_shift : OpenShiftItem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "schedulingGroupId")]
  property scheduling_group_id : String?
  @[JSON::Field(key: "sharedOpenShift")]
  property shared_open_shift : OpenShiftItem?
end
