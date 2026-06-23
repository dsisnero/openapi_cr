require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./manager/Ref/ref_request_builder"


class UserIdItemRequestBuilder < BaseRequestBuilder
  def activities
    ActivitiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def agreement_acceptances
    AgreementAcceptancesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def app_role_assignments
    AppRoleAssignmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def authentication
    AuthenticationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def calendar
    CalendarRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def calendar_groups
    CalendarGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def calendar_view
    CalendarViewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def calendars
    CalendarsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def chats
    ChatsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def contact_folders
    ContactFoldersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def contacts
    ContactsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def created_objects
    CreatedObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def device_management_troubleshooting_events
    DeviceManagementTroubleshootingEventsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def direct_reports
    DirectReportsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def drive
    DriveRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def drives
    DrivesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def events
    EventsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def extensions
    ExtensionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def followed_sites
    FollowedSitesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def inference_classification
    InferenceClassificationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def insights
    InsightsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def joined_teams
    JoinedTeamsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def license_details
    LicenseDetailsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def mail_folders
    MailFoldersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def managed_app_registrations
    ManagedAppRegistrationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def managed_devices
    ManagedDevicesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def manager
    ManagerRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def member_of
    MemberOfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def messages
    MessagesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_assign_license
    MicrosoftGraphAssignLicenseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_change_password
    MicrosoftGraphChangePasswordRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_check_member_groups
    MicrosoftGraphCheckMemberGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_check_member_objects
    MicrosoftGraphCheckMemberObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_export_device_and_app_management_data
    MicrosoftGraphExportDeviceAndAppManagementDataRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_export_personal_data
    MicrosoftGraphExportPersonalDataRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_find_meeting_times
    MicrosoftGraphFindMeetingTimesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_mail_tips
    MicrosoftGraphGetMailTipsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_managed_app_diagnostic_statuses
    MicrosoftGraphGetManagedAppDiagnosticStatusesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_managed_app_policies
    MicrosoftGraphGetManagedAppPoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_managed_devices_with_app_failures
    MicrosoftGraphGetManagedDevicesWithAppFailuresRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_member_groups
    MicrosoftGraphGetMemberGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_member_objects
    MicrosoftGraphGetMemberObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_remove_all_devices_from_management
    MicrosoftGraphRemoveAllDevicesFromManagementRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_reprocess_license_assignment
    MicrosoftGraphReprocessLicenseAssignmentRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_restore
    MicrosoftGraphRestoreRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_revoke_sign_in_sessions
    MicrosoftGraphRevokeSignInSessionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_send_mail
    MicrosoftGraphSendMailRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_translate_exchange_ids
    MicrosoftGraphTranslateExchangeIdsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_wipe_managed_app_registrations_by_device_tag
    MicrosoftGraphWipeManagedAppRegistrationsByDeviceTagRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_skip_with_skip
    MicrosoftGraphWithSkipWithSkipRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_startdatetime_with_startdatetime
    MicrosoftGraphWithStartdatetimeWithStartdatetimeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def oauth2_permission_grants
    Oauth2PermissionGrantsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def onenote
    OnenoteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def online_meetings
    OnlineMeetingsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def outlook
    OutlookRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def owned_devices
    OwnedDevicesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def owned_objects
    OwnedObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def people
    PeopleRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def photo
    PhotoRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def photos
    PhotosRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def planner
    PlannerRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def presence
    PresenceRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def registered_devices
    RegisteredDevicesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def scoped_role_member_of
    ScopedRoleMemberOfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def settings
    SettingsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def teamwork
    TeamworkRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def todo
    TodoRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def transitive_member_of
    TransitiveMemberOfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/users/{user%2Did}{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def delete(request_configuration : RequestConfiguration? = nil) : Channel(Nil)
    request_info = to_delete_request_information(request_configuration)
    @request_adapter.send_no_content(request_info)
  end

  private def to_delete_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "DELETE",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(User)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, User)
  end

  private def to_get_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "GET",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def patch(body : User, request_configuration : RequestConfiguration? = nil) : Channel(User)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, User)
  end

  private def to_patch_request_information(body : User, request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "PATCH",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Content-Type", "application/json")
    request_info.body = body.to_json.to_slice
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    UserIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
