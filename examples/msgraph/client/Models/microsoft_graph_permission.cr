require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPermission < Entity
  include Serde::Auto

  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  @[JSON::Field(key: "grantedTo")]
  property granted_to : IdentitySet?
  @[JSON::Field(key: "grantedToIdentities")]
  property granted_to_identities : IdentitySet?
  @[JSON::Field(key: "grantedToIdentitiesV2")]
  property granted_to_identities_v2 : SharePointIdentitySet?
  @[JSON::Field(key: "grantedToV2")]
  property granted_to_v2 : SharePointIdentitySet?
  @[JSON::Field(key: "hasPassword")]
  property has_password : Bool?
  @[JSON::Field(key: "inheritedFrom")]
  property inherited_from : ItemReference?
  property invitation : SharingInvitation?
  property link : SharingLink?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property roles : Array(String)?
  @[JSON::Field(key: "shareId")]
  property share_id : String?
end
