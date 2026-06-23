require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRemoteItem
  include Serde::Auto

  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property file : File?
  @[JSON::Field(key: "fileSystemInfo")]
  property file_system_info : FileSystemInfo?
  property folder : Folder?
  property id : String?
  property image : Image?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : IdentitySet?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property package : Package?
  @[JSON::Field(key: "parentReference")]
  property parent_reference : ItemReference?
  property shared : Shared?
  @[JSON::Field(key: "sharepointIds")]
  property sharepoint_ids : SharepointIds?
  property size : Int32?
  @[JSON::Field(key: "specialFolder")]
  property special_folder : SpecialFolder?
  property video : Video?
  @[JSON::Field(key: "webDavUrl")]
  property web_dav_url : String?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
