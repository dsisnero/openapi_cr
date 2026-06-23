require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphServicePrincipal < DirectoryObject
  include Serde::Auto

  @[JSON::Field(key: "accountEnabled")]
  property account_enabled : Bool?
  @[JSON::Field(key: "addIns")]
  property add_ins : Array(JSON::Any)?
  @[JSON::Field(key: "alternativeNames")]
  property alternative_names : Array(String)?
  @[JSON::Field(key: "appDescription")]
  property app_description : String?
  @[JSON::Field(key: "appDisplayName")]
  property app_display_name : String?
  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "appOwnerOrganizationId")]
  property app_owner_organization_id : String?
  @[JSON::Field(key: "appRoleAssignedTo")]
  property app_role_assigned_to : Array(JSON::Any)?
  @[JSON::Field(key: "appRoleAssignmentRequired")]
  property app_role_assignment_required : Bool?
  @[JSON::Field(key: "appRoleAssignments")]
  property app_role_assignments : Array(JSON::Any)?
  @[JSON::Field(key: "appRoles")]
  property app_roles : Array(JSON::Any)?
  @[JSON::Field(key: "applicationTemplateId")]
  property application_template_id : String?
  @[JSON::Field(key: "claimsMappingPolicies")]
  property claims_mapping_policies : Array(JSON::Any)?
  @[JSON::Field(key: "createdObjects")]
  property created_objects : Array(JSON::Any)?
  @[JSON::Field(key: "delegatedPermissionClassifications")]
  property delegated_permission_classifications : Array(JSON::Any)?
  property description : String?
  @[JSON::Field(key: "disabledByMicrosoftStatus")]
  property disabled_by_microsoft_status : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property endpoints : Array(JSON::Any)?
  @[JSON::Field(key: "federatedIdentityCredentials")]
  property federated_identity_credentials : Array(JSON::Any)?
  @[JSON::Field(key: "homeRealmDiscoveryPolicies")]
  property home_realm_discovery_policies : Array(JSON::Any)?
  property homepage : String?
  property info : InformationalUrl?
  @[JSON::Field(key: "keyCredentials")]
  property key_credentials : Array(JSON::Any)?
  @[JSON::Field(key: "loginUrl")]
  property login_url : String?
  @[JSON::Field(key: "logoutUrl")]
  property logout_url : String?
  @[JSON::Field(key: "memberOf")]
  property member_of : Array(JSON::Any)?
  property notes : String?
  @[JSON::Field(key: "notificationEmailAddresses")]
  property notification_email_addresses : Array(String)?
  @[JSON::Field(key: "oauth2PermissionGrants")]
  property oauth2_permission_grants : Array(JSON::Any)?
  @[JSON::Field(key: "oauth2PermissionScopes")]
  property oauth2_permission_scopes : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "ownedObjects")]
  property owned_objects : Array(JSON::Any)?
  property owners : Array(JSON::Any)?
  @[JSON::Field(key: "passwordCredentials")]
  property password_credentials : Array(JSON::Any)?
  @[JSON::Field(key: "preferredSingleSignOnMode")]
  property preferred_single_sign_on_mode : String?
  @[JSON::Field(key: "preferredTokenSigningKeyThumbprint")]
  property preferred_token_signing_key_thumbprint : String?
  @[JSON::Field(key: "replyUrls")]
  property reply_urls : Array(String)?
  @[JSON::Field(key: "resourceSpecificApplicationPermissions")]
  property resource_specific_application_permissions : Array(JSON::Any)?
  @[JSON::Field(key: "samlSingleSignOnSettings")]
  property saml_single_sign_on_settings : SamlSingleSignOnSettings?
  @[JSON::Field(key: "servicePrincipalNames")]
  property service_principal_names : Array(String)?
  @[JSON::Field(key: "servicePrincipalType")]
  property service_principal_type : String?
  @[JSON::Field(key: "signInAudience")]
  property sign_in_audience : String?
  property tags : Array(String)?
  @[JSON::Field(key: "tokenEncryptionKeyId")]
  property token_encryption_key_id : String?
  @[JSON::Field(key: "tokenIssuancePolicies")]
  property token_issuance_policies : Array(JSON::Any)?
  @[JSON::Field(key: "tokenLifetimePolicies")]
  property token_lifetime_policies : Array(JSON::Any)?
  @[JSON::Field(key: "transitiveMemberOf")]
  property transitive_member_of : Array(JSON::Any)?
  @[JSON::Field(key: "verifiedPublisher")]
  property verified_publisher : VerifiedPublisher?
end
