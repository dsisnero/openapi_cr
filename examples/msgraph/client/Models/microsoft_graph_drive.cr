require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDrive < BaseItem
  include Serde::Auto

  property bundles : Array(JSON::Any)?
  @[JSON::Field(key: "driveType")]
  property drive_type : String?
  property following : Array(JSON::Any)?
  property items : Array(JSON::Any)?
  property list : List?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property owner : IdentitySet?
  property quota : Quota?
  property root : DriveItem?
  @[JSON::Field(key: "sharePointIds")]
  property share_point_ids : SharepointIds?
  property special : Array(JSON::Any)?
  property system : SystemFacet?
end
