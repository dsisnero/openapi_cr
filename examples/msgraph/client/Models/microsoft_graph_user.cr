require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUser < DirectoryObject
  include Serde::Auto

  @[JSON::Field(key: "aboutMe")]
  property about_me : String?
  @[JSON::Field(key: "accountEnabled")]
  property account_enabled : Bool?
  property activities : Array(JSON::Any)?
  @[JSON::Field(key: "ageGroup")]
  property age_group : String?
  @[JSON::Field(key: "agreementAcceptances")]
  property agreement_acceptances : Array(JSON::Any)?
  @[JSON::Field(key: "appRoleAssignments")]
  property app_role_assignments : Array(JSON::Any)?
  @[JSON::Field(key: "assignedLicenses")]
  property assigned_licenses : Array(JSON::Any)?
  @[JSON::Field(key: "assignedPlans")]
  property assigned_plans : Array(JSON::Any)?
  property authentication : Authentication?
  @[JSON::Field(key: "authorizationInfo")]
  property authorization_info : AuthorizationInfo?
  property birthday : String?
  @[JSON::Field(key: "businessPhones")]
  property business_phones : Array(String)?
  property calendar : Calendar?
  @[JSON::Field(key: "calendarGroups")]
  property calendar_groups : Array(JSON::Any)?
  @[JSON::Field(key: "calendarView")]
  property calendar_view : Array(JSON::Any)?
  property calendars : Array(JSON::Any)?
  property chats : Array(JSON::Any)?
  property city : String?
  @[JSON::Field(key: "companyName")]
  property company_name : String?
  @[JSON::Field(key: "consentProvidedForMinor")]
  property consent_provided_for_minor : String?
  @[JSON::Field(key: "contactFolders")]
  property contact_folders : Array(JSON::Any)?
  property contacts : Array(JSON::Any)?
  property country : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "createdObjects")]
  property created_objects : Array(JSON::Any)?
  @[JSON::Field(key: "creationType")]
  property creation_type : String?
  property department : String?
  @[JSON::Field(key: "deviceEnrollmentLimit")]
  property device_enrollment_limit : Int32?
  @[JSON::Field(key: "deviceManagementTroubleshootingEvents")]
  property device_management_troubleshooting_events : Array(JSON::Any)?
  @[JSON::Field(key: "directReports")]
  property direct_reports : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property drive : Drive?
  property drives : Array(JSON::Any)?
  @[JSON::Field(key: "employeeHireDate")]
  property employee_hire_date : String?
  @[JSON::Field(key: "employeeId")]
  property employee_id : String?
  @[JSON::Field(key: "employeeLeaveDateTime")]
  property employee_leave_date_time : String?
  @[JSON::Field(key: "employeeOrgData")]
  property employee_org_data : EmployeeOrgData?
  @[JSON::Field(key: "employeeType")]
  property employee_type : String?
  property events : Array(JSON::Any)?
  property extensions : Array(JSON::Any)?
  @[JSON::Field(key: "externalUserState")]
  property external_user_state : String?
  @[JSON::Field(key: "externalUserStateChangeDateTime")]
  property external_user_state_change_date_time : String?
  @[JSON::Field(key: "faxNumber")]
  property fax_number : String?
  @[JSON::Field(key: "followedSites")]
  property followed_sites : Array(JSON::Any)?
  @[JSON::Field(key: "givenName")]
  property given_name : String?
  @[JSON::Field(key: "hireDate")]
  property hire_date : String?
  property identities : ObjectIdentity?
  @[JSON::Field(key: "imAddresses")]
  property im_addresses : Array(String)?
  @[JSON::Field(key: "inferenceClassification")]
  property inference_classification : InferenceClassification?
  property insights : OfficeGraphInsights?
  property interests : Array(String)?
  @[JSON::Field(key: "isResourceAccount")]
  property is_resource_account : Bool?
  @[JSON::Field(key: "jobTitle")]
  property job_title : String?
  @[JSON::Field(key: "joinedTeams")]
  property joined_teams : Array(JSON::Any)?
  @[JSON::Field(key: "lastPasswordChangeDateTime")]
  property last_password_change_date_time : String?
  @[JSON::Field(key: "legalAgeGroupClassification")]
  property legal_age_group_classification : String?
  @[JSON::Field(key: "licenseAssignmentStates")]
  property license_assignment_states : LicenseAssignmentState?
  @[JSON::Field(key: "licenseDetails")]
  property license_details : Array(JSON::Any)?
  property mail : String?
  @[JSON::Field(key: "mailFolders")]
  property mail_folders : Array(JSON::Any)?
  @[JSON::Field(key: "mailNickname")]
  property mail_nickname : String?
  @[JSON::Field(key: "mailboxSettings")]
  property mailbox_settings : MailboxSettings?
  @[JSON::Field(key: "managedAppRegistrations")]
  property managed_app_registrations : Array(JSON::Any)?
  @[JSON::Field(key: "managedDevices")]
  property managed_devices : Array(JSON::Any)?
  property manager : DirectoryObject?
  @[JSON::Field(key: "memberOf")]
  property member_of : Array(JSON::Any)?
  property messages : Array(JSON::Any)?
  @[JSON::Field(key: "mobilePhone")]
  property mobile_phone : String?
  @[JSON::Field(key: "mySite")]
  property my_site : String?
  @[JSON::Field(key: "oauth2PermissionGrants")]
  property oauth2_permission_grants : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "officeLocation")]
  property office_location : String?
  @[JSON::Field(key: "onPremisesDistinguishedName")]
  property on_premises_distinguished_name : String?
  @[JSON::Field(key: "onPremisesDomainName")]
  property on_premises_domain_name : String?
  @[JSON::Field(key: "onPremisesExtensionAttributes")]
  property on_premises_extension_attributes : OnPremisesExtensionAttributes?
  @[JSON::Field(key: "onPremisesImmutableId")]
  property on_premises_immutable_id : String?
  @[JSON::Field(key: "onPremisesLastSyncDateTime")]
  property on_premises_last_sync_date_time : String?
  @[JSON::Field(key: "onPremisesProvisioningErrors")]
  property on_premises_provisioning_errors : OnPremisesProvisioningError?
  @[JSON::Field(key: "onPremisesSamAccountName")]
  property on_premises_sam_account_name : String?
  @[JSON::Field(key: "onPremisesSecurityIdentifier")]
  property on_premises_security_identifier : String?
  @[JSON::Field(key: "onPremisesSyncEnabled")]
  property on_premises_sync_enabled : Bool?
  @[JSON::Field(key: "onPremisesUserPrincipalName")]
  property on_premises_user_principal_name : String?
  property onenote : Onenote?
  @[JSON::Field(key: "onlineMeetings")]
  property online_meetings : Array(JSON::Any)?
  @[JSON::Field(key: "otherMails")]
  property other_mails : Array(String)?
  property outlook : OutlookUser?
  @[JSON::Field(key: "ownedDevices")]
  property owned_devices : Array(JSON::Any)?
  @[JSON::Field(key: "ownedObjects")]
  property owned_objects : Array(JSON::Any)?
  @[JSON::Field(key: "passwordPolicies")]
  property password_policies : String?
  @[JSON::Field(key: "passwordProfile")]
  property password_profile : PasswordProfile?
  @[JSON::Field(key: "pastProjects")]
  property past_projects : Array(String)?
  property people : Array(JSON::Any)?
  property photo : ProfilePhoto?
  property photos : Array(JSON::Any)?
  property planner : PlannerUser?
  @[JSON::Field(key: "postalCode")]
  property postal_code : String?
  @[JSON::Field(key: "preferredDataLocation")]
  property preferred_data_location : String?
  @[JSON::Field(key: "preferredLanguage")]
  property preferred_language : String?
  @[JSON::Field(key: "preferredName")]
  property preferred_name : String?
  property presence : Presence?
  @[JSON::Field(key: "provisionedPlans")]
  property provisioned_plans : Array(JSON::Any)?
  @[JSON::Field(key: "proxyAddresses")]
  property proxy_addresses : Array(String)?
  @[JSON::Field(key: "registeredDevices")]
  property registered_devices : Array(JSON::Any)?
  property responsibilities : Array(String)?
  property schools : Array(String)?
  @[JSON::Field(key: "scopedRoleMemberOf")]
  property scoped_role_member_of : Array(JSON::Any)?
  @[JSON::Field(key: "securityIdentifier")]
  property security_identifier : String?
  property settings : UserSettings?
  @[JSON::Field(key: "showInAddressList")]
  property show_in_address_list : Bool?
  @[JSON::Field(key: "signInSessionsValidFromDateTime")]
  property sign_in_sessions_valid_from_date_time : String?
  property skills : Array(String)?
  property state : String?
  @[JSON::Field(key: "streetAddress")]
  property street_address : String?
  property surname : String?
  property teamwork : UserTeamwork?
  property todo : Todo?
  @[JSON::Field(key: "transitiveMemberOf")]
  property transitive_member_of : Array(JSON::Any)?
  @[JSON::Field(key: "usageLocation")]
  property usage_location : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
  @[JSON::Field(key: "userType")]
  property user_type : String?
end
