require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./admin/admin_request_builder"
require "./users/item/agreementAcceptances/agreement_acceptances_request_builder"
require "./identityGovernance/termsOfUse/agreements/agreements_request_builder"
require "./appCatalogs/app_catalogs_request_builder"
require "./applicationTemplates/application_templates_request_builder"
require "./applications/applications_request_builder"
require "./auditLogs/audit_logs_request_builder"
require "./policies/authenticationMethodsPolicy/authenticationMethodConfigurations/authentication_method_configurations_request_builder"
require "./policies/authenticationMethodsPolicy/authentication_methods_policy_request_builder"
require "./organization/item/branding/branding_request_builder"
require "./organization/item/certificateBasedAuthConfiguration/certificate_based_auth_configuration_request_builder"
require "./users/item/chats/chats_request_builder"
require "./communications/communications_request_builder"
require "./compliance/compliance_request_builder"
require "./external/connections/connections_request_builder"
require "./users/item/contacts/contacts_request_builder"
require "./contracts/contracts_request_builder"
require "./dataPolicyOperations/data_policy_operations_request_builder"
require "./deviceAppManagement/device_app_management_request_builder"
require "./deviceManagement/device_management_request_builder"
require "./devices/devices_request_builder"
require "./roleManagement/directory/directory_request_builder"
require "./directoryObjects/directory_objects_request_builder"
require "./directoryRoleTemplates/directory_role_templates_request_builder"
require "./directoryRoles/directory_roles_request_builder"
require "./domainDnsRecords/domain_dns_records_request_builder"
require "./domains/domains_request_builder"
require "./users/item/drives/drives_request_builder"
require "./education/education_request_builder"
require "./external/external_request_builder"
require "./groups/item/groupLifecyclePolicies/group_lifecycle_policies_request_builder"
require "./groupSettingTemplates/group_setting_templates_request_builder"
require "./groupSettings/group_settings_request_builder"
require "./sites/item/termStores/item/groups/groups_request_builder"
require "./identity/identity_request_builder"
require "./identityGovernance/identity_governance_request_builder"
require "./identityProtection/identity_protection_request_builder"
require "./identityProviders/identity_providers_request_builder"
require "./informationProtection/information_protection_request_builder"
require "./invitations/invitations_request_builder"
require "./organization/item/branding/localizations/localizations_request_builder"
require "./me/me_request_builder"
require "./users/item/oauth2PermissionGrants/oauth2_permission_grants_request_builder"
require "./organization/organization_request_builder"
require "./permissionGrants/permission_grants_request_builder"
require "./places/places_request_builder"
require "./users/item/planner/planner_request_builder"
require "./policies/policies_request_builder"
require "./print/print_request_builder"
require "./privacy/privacy_request_builder"
require "./reports/reports_request_builder"
require "./roleManagement/role_management_request_builder"
require "./schemaExtensions/schema_extensions_request_builder"
require "./scopedRoleMemberships/scoped_role_memberships_request_builder"
require "./search/search_request_builder"
require "./security/security_request_builder"
require "./servicePrincipals/service_principals_request_builder"
require "./shares/shares_request_builder"
require "./sites/item/sites/sites_request_builder"
require "./solutions/solutions_request_builder"
require "./subscribedSkus/subscribed_skus_request_builder"
require "./subscriptions/subscriptions_request_builder"
require "./teams/teams_request_builder"
require "./teamsTemplates/teams_templates_request_builder"
require "./users/item/teamwork/teamwork_request_builder"
require "./tenantRelationships/tenant_relationships_request_builder"
require "./users/item/managedDevices/item/users/users_request_builder"


class ApiClient
  def admin
    AdminRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def agreement_acceptances
    AgreementAcceptancesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def agreements
    AgreementsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def app_catalogs
    AppCatalogsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def application_templates
    ApplicationTemplatesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def applications
    ApplicationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def audit_logs
    AuditLogsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def authentication_method_configurations
    AuthenticationMethodConfigurationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def authentication_methods_policy
    AuthenticationMethodsPolicyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def branding
    BrandingRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def certificate_based_auth_configuration
    CertificateBasedAuthConfigurationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def chats
    ChatsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def communications
    CommunicationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def compliance
    ComplianceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def connections
    ConnectionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def contacts
    ContactsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def contracts
    ContractsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def data_policy_operations
    DataPolicyOperationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_app_management
    DeviceAppManagementRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_management
    DeviceManagementRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def devices
    DevicesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def directory
    DirectoryRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def directory_objects
    DirectoryObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def directory_role_templates
    DirectoryRoleTemplatesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def directory_roles
    DirectoryRolesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def domain_dns_records
    DomainDnsRecordsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def domains
    DomainsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def drives
    DrivesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def education
    EducationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def external
    ExternalRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def group_lifecycle_policies
    GroupLifecyclePoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def group_setting_templates
    GroupSettingTemplatesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def group_settings
    GroupSettingsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def groups
    GroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def identity
    IdentityRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def identity_governance
    IdentityGovernanceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def identity_protection
    IdentityProtectionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def identity_providers
    IdentityProvidersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def information_protection
    InformationProtectionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def invitations
    InvitationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def localizations
    LocalizationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def me
    MeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def oauth2_permission_grants
    Oauth2PermissionGrantsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def organization
    OrganizationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter path_parameters : Hash(String, String) = {} of String => String
  def permission_grants
    PermissionGrantsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def places
    PlacesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def planner
    PlannerRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def policies
    PoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def print
    PrintRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def privacy
    PrivacyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def reports
    ReportsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter request_adapter : RequestAdapter
  def role_management
    RoleManagementRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def schema_extensions
    SchemaExtensionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def scoped_role_memberships
    ScopedRoleMembershipsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def search
    SearchRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def security
    SecurityRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def service_principals
    ServicePrincipalsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def shares
    SharesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def sites
    SitesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def solutions
    SolutionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def subscribed_skus
    SubscribedSkusRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def subscriptions
    SubscriptionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def teams
    TeamsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def teams_templates
    TeamsTemplatesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def teamwork
    TeamworkRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def tenant_relationships
    TenantRelationshipsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/"
  def users
    UsersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  API_ROOT = "https://graph.microsoft.com/v1.0"
  HOST    = "graph.microsoft.com"

  def initialize
    initialize(StdlibRequestAdapter.new(API_ROOT))
  end

  def initialize(@request_adapter : RequestAdapter)
    if @request_adapter.base_url.empty?
      @request_adapter.base_url = API_ROOT
    end
    @path_parameters = {"baseurl" => @request_adapter.base_url}
  end

  def self.with_pat(token : String) : self
    auth = BearerTokenAccessTokenProvider.new(token)
    provider = BaseBearerTokenAuthenticationProvider.new(auth)
    adapter = StdlibRequestAdapter.new(API_ROOT, auth_provider: provider)
    new(adapter)
  end

  def self.anonymous : self
    new(StdlibRequestAdapter.new(API_ROOT))
  end

  def self.create_token_store(app_id : String) : TokenStore
    TokenStore.new(XdgTokenStore.default_path_for(app_id: app_id, host: HOST))
  end
end
