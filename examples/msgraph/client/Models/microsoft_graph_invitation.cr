require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphInvitation < Entity
  include Serde::Auto

  @[JSON::Field(key: "inviteRedeemUrl")]
  property invite_redeem_url : String?
  @[JSON::Field(key: "inviteRedirectUrl")]
  property invite_redirect_url : String?
  @[JSON::Field(key: "invitedUser")]
  property invited_user : User?
  @[JSON::Field(key: "invitedUserDisplayName")]
  property invited_user_display_name : String?
  @[JSON::Field(key: "invitedUserEmailAddress")]
  property invited_user_email_address : String?
  @[JSON::Field(key: "invitedUserMessageInfo")]
  property invited_user_message_info : InvitedUserMessageInfo?
  @[JSON::Field(key: "invitedUserType")]
  property invited_user_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "resetRedemption")]
  property reset_redemption : Bool?
  @[JSON::Field(key: "sendInvitationMessage")]
  property send_invitation_message : Bool?
  property status : String?
end
