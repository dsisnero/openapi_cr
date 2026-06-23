require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphListItem < BaseItem
  include Serde::Auto

  property analytics : ItemAnalytics?
  @[JSON::Field(key: "contentType")]
  property content_type : ContentTypeInfo?
  @[JSON::Field(key: "documentSetVersions")]
  property document_set_versions : Array(JSON::Any)?
  @[JSON::Field(key: "driveItem")]
  property drive_item : DriveItem?
  property fields : FieldValueSet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sharepointIds")]
  property sharepoint_ids : SharepointIds?
  property versions : Array(JSON::Any)?
end
