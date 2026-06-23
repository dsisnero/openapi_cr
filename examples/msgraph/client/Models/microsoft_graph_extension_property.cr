require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphExtensionProperty < DirectoryObject
  include Serde::Auto

  @[JSON::Field(key: "appDisplayName")]
  property app_display_name : String?
  @[JSON::Field(key: "dataType")]
  property data_type : String?
  @[JSON::Field(key: "isSyncedFromOnPremises")]
  property is_synced_from_on_premises : Bool?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "targetObjects")]
  property target_objects : Array(String)?
end
