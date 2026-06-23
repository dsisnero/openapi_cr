require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConnectedOrganization < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "externalSponsors")]
  property external_sponsors : Array(JSON::Any)?
  @[JSON::Field(key: "identitySources")]
  property identity_sources : IdentitySource?
  @[JSON::Field(key: "internalSponsors")]
  property internal_sponsors : Array(JSON::Any)?
  @[JSON::Field(key: "modifiedDateTime")]
  property modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property state : ConnectedOrganizationState?
end
