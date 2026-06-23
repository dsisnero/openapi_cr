require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSharingInvitation
  include Serde::Auto

  property email : String?
  @[JSON::Field(key: "invitedBy")]
  property invited_by : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "redeemedBy")]
  property redeemed_by : String?
  @[JSON::Field(key: "signInRequired")]
  property sign_in_required : Bool?
end
