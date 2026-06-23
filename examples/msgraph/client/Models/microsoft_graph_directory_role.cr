require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDirectoryRole < DirectoryObject
  include Serde::Auto

  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property members : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "roleTemplateId")]
  property role_template_id : String?
  @[JSON::Field(key: "scopedMembers")]
  property scoped_members : Array(JSON::Any)?
end
