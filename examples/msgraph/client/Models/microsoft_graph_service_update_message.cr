require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphServiceUpdateMessage < ServiceAnnouncementBase
  include Serde::Auto

  @[JSON::Field(key: "actionRequiredByDateTime")]
  property action_required_by_date_time : String?
  property attachments : Array(JSON::Any)?
  @[JSON::Field(key: "attachmentsArchive")]
  property attachments_archive : Bytes?
  property body : ItemBody?
  property category : ServiceUpdateCategory?
  @[JSON::Field(key: "hasAttachments")]
  property has_attachments : Bool?
  @[JSON::Field(key: "isMajorChange")]
  property is_major_change : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property services : Array(String)?
  property severity : ServiceUpdateSeverity?
  property tags : Array(String)?
  @[JSON::Field(key: "viewPoint")]
  property view_point : ServiceUpdateMessageViewpoint?
end
