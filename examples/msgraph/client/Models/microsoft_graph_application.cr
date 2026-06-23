require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphApplication < DirectoryObject
  include Serde::Auto

  @[JSON::Field(key: "addIns")]
  property add_ins : Array(JSON::Any)?
  property api : ApiApplication?
  @[JSON::Field(key: "appId")]
  property app_id : String?
  @[JSON::Field(key: "appRoles")]
  property app_roles : Array(JSON::Any)?
  @[JSON::Field(key: "applicationTemplateId")]
  property application_template_id : String?
  property certification : Certification?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "createdOnBehalfOf")]
  property created_on_behalf_of : DirectoryObject?
  @[JSON::Field(key: "defaultRedirectUri")]
  property default_redirect_uri : String?
  property description : String?
  @[JSON::Field(key: "disabledByMicrosoftStatus")]
  property disabled_by_microsoft_status : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "extensionProperties")]
  property extension_properties : Array(JSON::Any)?
  @[JSON::Field(key: "federatedIdentityCredentials")]
  property federated_identity_credentials : Array(JSON::Any)?
  @[JSON::Field(key: "groupMembershipClaims")]
  property group_membership_claims : String?
  @[JSON::Field(key: "homeRealmDiscoveryPolicies")]
  property home_realm_discovery_policies : Array(JSON::Any)?
  @[JSON::Field(key: "identifierUris")]
  property identifier_uris : Array(String)?
  property info : InformationalUrl?
  @[JSON::Field(key: "isDeviceOnlyAuthSupported")]
  property is_device_only_auth_supported : Bool?
  @[JSON::Field(key: "isFallbackPublicClient")]
  property is_fallback_public_client : Bool?
  @[JSON::Field(key: "keyCredentials")]
  property key_credentials : Array(JSON::Any)?
  property logo : Bytes?
  property notes : String?
  @[JSON::Field(key: "oauth2RequirePostResponse")]
  property oauth2_require_post_response : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "optionalClaims")]
  property optional_claims : OptionalClaims?
  property owners : Array(JSON::Any)?
  @[JSON::Field(key: "parentalControlSettings")]
  property parental_control_settings : ParentalControlSettings?
  @[JSON::Field(key: "passwordCredentials")]
  property password_credentials : Array(JSON::Any)?
  @[JSON::Field(key: "publicClient")]
  property public_client : PublicClientApplication?
  @[JSON::Field(key: "publisherDomain")]
  property publisher_domain : String?
  @[JSON::Field(key: "requestSignatureVerification")]
  property request_signature_verification : RequestSignatureVerification?
  @[JSON::Field(key: "requiredResourceAccess")]
  property required_resource_access : Array(JSON::Any)?
  @[JSON::Field(key: "samlMetadataUrl")]
  property saml_metadata_url : String?
  @[JSON::Field(key: "serviceManagementReference")]
  property service_management_reference : String?
  @[JSON::Field(key: "signInAudience")]
  property sign_in_audience : String?
  property spa : SpaApplication?
  property tags : Array(String)?
  @[JSON::Field(key: "tokenEncryptionKeyId")]
  property token_encryption_key_id : String?
  @[JSON::Field(key: "tokenIssuancePolicies")]
  property token_issuance_policies : Array(JSON::Any)?
  @[JSON::Field(key: "tokenLifetimePolicies")]
  property token_lifetime_policies : Array(JSON::Any)?
  @[JSON::Field(key: "verifiedPublisher")]
  property verified_publisher : VerifiedPublisher?
  property web : WebApplication?
end
