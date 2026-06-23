require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphGroup < DirectoryObject
  include Serde::Auto

  @[JSON::Field(key: "acceptedSenders")]
  property accepted_senders : Array(JSON::Any)?
  @[JSON::Field(key: "allowExternalSenders")]
  property allow_external_senders : Bool?
  @[JSON::Field(key: "appRoleAssignments")]
  property app_role_assignments : Array(JSON::Any)?
  @[JSON::Field(key: "assignedLabels")]
  property assigned_labels : AssignedLabel?
  @[JSON::Field(key: "assignedLicenses")]
  property assigned_licenses : AssignedLicense?
  @[JSON::Field(key: "autoSubscribeNewMembers")]
  property auto_subscribe_new_members : Bool?
  property calendar : Calendar?
  @[JSON::Field(key: "calendarView")]
  property calendar_view : Array(JSON::Any)?
  property classification : String?
  property conversations : Array(JSON::Any)?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "createdOnBehalfOf")]
  property created_on_behalf_of : DirectoryObject?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property drive : Drive?
  property drives : Array(JSON::Any)?
  property events : Array(JSON::Any)?
  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  property extensions : Array(JSON::Any)?
  @[JSON::Field(key: "groupLifecyclePolicies")]
  property group_lifecycle_policies : Array(JSON::Any)?
  @[JSON::Field(key: "groupTypes")]
  property group_types : Array(String)?
  @[JSON::Field(key: "hasMembersWithLicenseErrors")]
  property has_members_with_license_errors : Bool?
  @[JSON::Field(key: "hideFromAddressLists")]
  property hide_from_address_lists : Bool?
  @[JSON::Field(key: "hideFromOutlookClients")]
  property hide_from_outlook_clients : Bool?
  @[JSON::Field(key: "isArchived")]
  property is_archived : Bool?
  @[JSON::Field(key: "isAssignableToRole")]
  property is_assignable_to_role : Bool?
  @[JSON::Field(key: "isSubscribedByMail")]
  property is_subscribed_by_mail : Bool?
  @[JSON::Field(key: "licenseProcessingState")]
  property license_processing_state : LicenseProcessingState?
  property mail : String?
  @[JSON::Field(key: "mailEnabled")]
  property mail_enabled : Bool?
  @[JSON::Field(key: "mailNickname")]
  property mail_nickname : String?
  @[JSON::Field(key: "memberOf")]
  property member_of : Array(JSON::Any)?
  property members : Array(JSON::Any)?
  @[JSON::Field(key: "membersWithLicenseErrors")]
  property members_with_license_errors : Array(JSON::Any)?
  @[JSON::Field(key: "membershipRule")]
  property membership_rule : String?
  @[JSON::Field(key: "membershipRuleProcessingState")]
  property membership_rule_processing_state : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onPremisesDomainName")]
  property on_premises_domain_name : String?
  @[JSON::Field(key: "onPremisesLastSyncDateTime")]
  property on_premises_last_sync_date_time : String?
  @[JSON::Field(key: "onPremisesNetBiosName")]
  property on_premises_net_bios_name : String?
  @[JSON::Field(key: "onPremisesProvisioningErrors")]
  property on_premises_provisioning_errors : OnPremisesProvisioningError?
  @[JSON::Field(key: "onPremisesSamAccountName")]
  property on_premises_sam_account_name : String?
  @[JSON::Field(key: "onPremisesSecurityIdentifier")]
  property on_premises_security_identifier : String?
  @[JSON::Field(key: "onPremisesSyncEnabled")]
  property on_premises_sync_enabled : Bool?
  property onenote : Onenote?
  property owners : Array(JSON::Any)?
  @[JSON::Field(key: "permissionGrants")]
  property permission_grants : Array(JSON::Any)?
  property photo : ProfilePhoto?
  property photos : Array(JSON::Any)?
  property planner : PlannerGroup?
  @[JSON::Field(key: "preferredDataLocation")]
  property preferred_data_location : String?
  @[JSON::Field(key: "preferredLanguage")]
  property preferred_language : String?
  @[JSON::Field(key: "proxyAddresses")]
  property proxy_addresses : Array(String)?
  @[JSON::Field(key: "rejectedSenders")]
  property rejected_senders : Array(JSON::Any)?
  @[JSON::Field(key: "renewedDateTime")]
  property renewed_date_time : String?
  @[JSON::Field(key: "securityEnabled")]
  property security_enabled : Bool?
  @[JSON::Field(key: "securityIdentifier")]
  property security_identifier : String?
  property settings : Array(JSON::Any)?
  property sites : Array(JSON::Any)?
  property team : Team?
  property theme : String?
  property threads : Array(JSON::Any)?
  @[JSON::Field(key: "transitiveMemberOf")]
  property transitive_member_of : Array(JSON::Any)?
  @[JSON::Field(key: "transitiveMembers")]
  property transitive_members : Array(JSON::Any)?
  @[JSON::Field(key: "unseenCount")]
  property unseen_count : Int32?
  property visibility : String?
end
