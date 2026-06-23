require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessPackageAssignmentRequestorSettings
  include Serde::Auto

  @[JSON::Field(key: "allowCustomAssignmentSchedule")]
  property allow_custom_assignment_schedule : Bool?
  @[JSON::Field(key: "enableOnBehalfRequestorsToAddAccess")]
  property enable_on_behalf_requestors_to_add_access : Bool?
  @[JSON::Field(key: "enableOnBehalfRequestorsToRemoveAccess")]
  property enable_on_behalf_requestors_to_remove_access : Bool?
  @[JSON::Field(key: "enableOnBehalfRequestorsToUpdateAccess")]
  property enable_on_behalf_requestors_to_update_access : Bool?
  @[JSON::Field(key: "enableTargetsToSelfAddAccess")]
  property enable_targets_to_self_add_access : Bool?
  @[JSON::Field(key: "enableTargetsToSelfRemoveAccess")]
  property enable_targets_to_self_remove_access : Bool?
  @[JSON::Field(key: "enableTargetsToSelfUpdateAccess")]
  property enable_targets_to_self_update_access : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onBehalfRequestors")]
  property on_behalf_requestors : SubjectSet?
end
