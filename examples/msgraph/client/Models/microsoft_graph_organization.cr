require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOrganization < DirectoryObject
  include Serde::Auto

  @[JSON::Field(key: "assignedPlans")]
  property assigned_plans : Array(JSON::Any)?
  property branding : OrganizationalBranding?
  @[JSON::Field(key: "businessPhones")]
  property business_phones : Array(String)?
  @[JSON::Field(key: "certificateBasedAuthConfiguration")]
  property certificate_based_auth_configuration : Array(JSON::Any)?
  property city : String?
  property country : String?
  @[JSON::Field(key: "countryLetterCode")]
  property country_letter_code : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "defaultUsageLocation")]
  property default_usage_location : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property extensions : Array(JSON::Any)?
  @[JSON::Field(key: "marketingNotificationEmails")]
  property marketing_notification_emails : Array(String)?
  @[JSON::Field(key: "mobileDeviceManagementAuthority")]
  property mobile_device_management_authority : MdmAuthority?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onPremisesLastSyncDateTime")]
  property on_premises_last_sync_date_time : String?
  @[JSON::Field(key: "onPremisesSyncEnabled")]
  property on_premises_sync_enabled : Bool?
  @[JSON::Field(key: "partnerTenantType")]
  property partner_tenant_type : PartnerTenantType?
  @[JSON::Field(key: "postalCode")]
  property postal_code : String?
  @[JSON::Field(key: "preferredLanguage")]
  property preferred_language : String?
  @[JSON::Field(key: "privacyProfile")]
  property privacy_profile : PrivacyProfile?
  @[JSON::Field(key: "provisionedPlans")]
  property provisioned_plans : Array(JSON::Any)?
  @[JSON::Field(key: "securityComplianceNotificationMails")]
  property security_compliance_notification_mails : Array(String)?
  @[JSON::Field(key: "securityComplianceNotificationPhones")]
  property security_compliance_notification_phones : Array(String)?
  property state : String?
  property street : String?
  @[JSON::Field(key: "technicalNotificationMails")]
  property technical_notification_mails : Array(String)?
  @[JSON::Field(key: "tenantType")]
  property tenant_type : String?
  @[JSON::Field(key: "verifiedDomains")]
  property verified_domains : Array(JSON::Any)?
end
