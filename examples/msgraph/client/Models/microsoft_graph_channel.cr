require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChannel < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property email : String?
  @[JSON::Field(key: "filesFolder")]
  property files_folder : DriveItem?
  @[JSON::Field(key: "isFavoriteByDefault")]
  property is_favorite_by_default : Bool?
  property members : Array(JSON::Any)?
  @[JSON::Field(key: "membershipType")]
  property membership_type : ChannelMembershipType?
  property messages : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sharedWithTeams")]
  property shared_with_teams : Array(JSON::Any)?
  property tabs : Array(JSON::Any)?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
