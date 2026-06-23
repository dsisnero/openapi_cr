require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDelegatedAdminRelationship < Entity
  include Serde::Auto

  @[JSON::Field(key: "accessAssignments")]
  property access_assignments : Array(JSON::Any)?
  @[JSON::Field(key: "accessDetails")]
  property access_details : DelegatedAdminAccessDetails?
  @[JSON::Field(key: "activatedDateTime")]
  property activated_date_time : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property customer : DelegatedAdminRelationshipCustomerParticipant?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property duration : String?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : Array(JSON::Any)?
  property requests : Array(JSON::Any)?
  property status : DelegatedAdminRelationshipStatus?
end
