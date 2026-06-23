require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTodoTaskList < Entity
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property extensions : Array(JSON::Any)?
  @[JSON::Field(key: "isOwner")]
  property is_owner : Bool?
  @[JSON::Field(key: "isShared")]
  property is_shared : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property tasks : Array(JSON::Any)?
  @[JSON::Field(key: "wellknownListName")]
  property wellknown_list_name : WellknownListName?
end
