require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDelegatedAdminAccessAssignment < Entity
  include Serde::Auto

  @[JSON::Field(key: "accessContainer")]
  property access_container : DelegatedAdminAccessContainer?
  @[JSON::Field(key: "accessDetails")]
  property access_details : DelegatedAdminAccessDetails?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property status : DelegatedAdminAccessAssignmentStatus?
end
