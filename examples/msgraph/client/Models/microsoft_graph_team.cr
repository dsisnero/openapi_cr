require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeam < Entity
  include Serde::Auto

  @[JSON::Field(key: "allChannels")]
  property all_channels : Array(JSON::Any)?
  property channels : Array(JSON::Any)?
  property classification : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "funSettings")]
  property fun_settings : TeamFunSettings?
  property group : Group?
  @[JSON::Field(key: "guestSettings")]
  property guest_settings : TeamGuestSettings?
  @[JSON::Field(key: "incomingChannels")]
  property incoming_channels : Array(JSON::Any)?
  @[JSON::Field(key: "installedApps")]
  property installed_apps : Array(JSON::Any)?
  @[JSON::Field(key: "internalId")]
  property internal_id : String?
  @[JSON::Field(key: "isArchived")]
  property is_archived : Bool?
  @[JSON::Field(key: "memberSettings")]
  property member_settings : TeamMemberSettings?
  property members : Array(JSON::Any)?
  @[JSON::Field(key: "messagingSettings")]
  property messaging_settings : TeamMessagingSettings?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property operations : Array(JSON::Any)?
  property photo : ProfilePhoto?
  @[JSON::Field(key: "primaryChannel")]
  property primary_channel : Channel?
  property schedule : Schedule?
  property specialization : TeamSpecialization?
  property summary : TeamSummary?
  property tags : Array(JSON::Any)?
  property template : TeamsTemplate?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
  property visibility : TeamVisibilityType?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
