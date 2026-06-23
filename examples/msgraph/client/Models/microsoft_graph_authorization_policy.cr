require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuthorizationPolicy < PolicyBase
  include Serde::Auto

  @[JSON::Field(key: "allowEmailVerifiedUsersToJoinOrganization")]
  property allow_email_verified_users_to_join_organization : Bool?
  @[JSON::Field(key: "allowInvitesFrom")]
  property allow_invites_from : AllowInvitesFrom?
  @[JSON::Field(key: "allowedToSignUpEmailBasedSubscriptions")]
  property allowed_to_sign_up_email_based_subscriptions : Bool?
  @[JSON::Field(key: "allowedToUseSSPR")]
  property allowed_to_use_sspr : Bool?
  @[JSON::Field(key: "blockMsolPowerShell")]
  property block_msol_power_shell : Bool?
  @[JSON::Field(key: "defaultUserRolePermissions")]
  property default_user_role_permissions : DefaultUserRolePermissions?
  @[JSON::Field(key: "guestUserRoleId")]
  property guest_user_role_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
