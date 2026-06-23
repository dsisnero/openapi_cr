require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDriveItem < BaseItem
  include Serde::Auto

  property analytics : ItemAnalytics?
  property audio : Audio?
  property bundle : Bundle?
  @[JSON::Field(key: "cTag")]
  property c_tag : String?
  property children : Array(JSON::Any)?
  property content : Bytes?
  property deleted : Deleted?
  property file : File?
  @[JSON::Field(key: "fileSystemInfo")]
  property file_system_info : FileSystemInfo?
  property folder : Folder?
  property image : Image?
  @[JSON::Field(key: "listItem")]
  property list_item : ListItem?
  property location : GeoCoordinates?
  property malware : Malware?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property package : Package?
  @[JSON::Field(key: "pendingOperations")]
  property pending_operations : PendingOperations?
  property permissions : Array(JSON::Any)?
  property photo : Photo?
  property publication : PublicationFacet?
  @[JSON::Field(key: "remoteItem")]
  property remote_item : RemoteItem?
  property root : Root?
  @[JSON::Field(key: "searchResult")]
  property search_result : SearchResult?
  property shared : Shared?
  @[JSON::Field(key: "sharepointIds")]
  property sharepoint_ids : SharepointIds?
  property size : Int32?
  @[JSON::Field(key: "specialFolder")]
  property special_folder : SpecialFolder?
  property subscriptions : Array(JSON::Any)?
  property thumbnails : Array(JSON::Any)?
  property versions : Array(JSON::Any)?
  property video : Video?
  @[JSON::Field(key: "webDavUrl")]
  property web_dav_url : String?
  property workbook : Workbook?
end
