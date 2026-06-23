require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./acceptedSenders/accepted_senders_request_builder"
require "./../../users/item/appRoleAssignments/app_role_assignments_request_builder"
require "./../../users/item/events/item/instances/item/calendar/calendar_request_builder"
require "./../../users/item/calendars/item/calendarView/calendar_view_request_builder"
require "./conversations/conversations_request_builder"
require "./createdOnBehalfOf/created_on_behalf_of_request_builder"
require "./../../users/item/drive/drive_request_builder"
require "./../../users/item/drives/drives_request_builder"
require "./../../users/item/events/events_request_builder"
require "./../../users/item/todo/lists/item/tasks/item/extensions/extensions_request_builder"
require "./groupLifecyclePolicies/group_lifecycle_policies_request_builder"
require "./../../users/item/memberOf/member_of_request_builder"
require "./../../users/item/joinedTeams/item/tags/item/members/members_request_builder"
require "./membersWithLicenseErrors/members_with_license_errors_request_builder"
require "./microsoftGraphAddfavorite/microsoft_graph_add_favorite_request_builder"
require "./../../users/item/microsoftGraphAssignlicense/microsoft_graph_assign_license_request_builder"
require "./microsoftGraphCheckgrantedpermissionsforapp/microsoft_graph_check_granted_permissions_for_app_request_builder"
require "./../../users/item/microsoftGraphCheckmembergroups/microsoft_graph_check_member_groups_request_builder"
require "./../../users/item/microsoftGraphCheckmemberobjects/microsoft_graph_check_member_objects_request_builder"
require "./../../users/item/microsoftGraphGetmembergroups/microsoft_graph_get_member_groups_request_builder"
require "./../../users/item/microsoftGraphGetmemberobjects/microsoft_graph_get_member_objects_request_builder"
require "./microsoftGraphRemovefavorite/microsoft_graph_remove_favorite_request_builder"
require "./microsoftGraphRenew/microsoft_graph_renew_request_builder"
require "./microsoftGraphResetunseencount/microsoft_graph_reset_unseen_count_request_builder"
require "./../../users/item/microsoftGraphRestore/microsoft_graph_restore_request_builder"
require "./microsoftGraphSubscribebymail/microsoft_graph_subscribe_by_mail_request_builder"
require "./microsoftGraphUnsubscribebymail/microsoft_graph_unsubscribe_by_mail_request_builder"
require "./../../users/microsoftGraphValidateproperties/microsoft_graph_validate_properties_request_builder"
require "./../../users/item/onenote/onenote_request_builder"
require "./../../servicePrincipals/item/owners/owners_request_builder"
require "./../../permissionGrants/permission_grants_request_builder"
require "./../../users/item/photo/photo_request_builder"
require "./../../users/item/photos/photos_request_builder"
require "./../../users/item/planner/planner_request_builder"
require "./rejectedSenders/rejected_senders_request_builder"
require "./../../users/item/settings/settings_request_builder"
require "./../../sites/item/sites/sites_request_builder"
require "./../../privacy/subjectRightsRequests/item/team/team_request_builder"
require "./threads/threads_request_builder"
require "./../../users/item/transitiveMemberOf/transitive_member_of_request_builder"
require "./transitiveMembers/transitive_members_request_builder"


class GroupIdItemRequestBuilder < BaseRequestBuilder
  def accepted_senders
    AcceptedSendersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def app_role_assignments
    AppRoleAssignmentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def calendar
    CalendarRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def calendar_view
    CalendarViewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def conversations
    ConversationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def created_on_behalf_of
    CreatedOnBehalfOfRequestBuilder.new(@path_parameters, @request_adapter)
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
  def group_lifecycle_policies
    GroupLifecyclePoliciesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def member_of
    MemberOfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def members
    MembersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def members_with_license_errors
    MembersWithLicenseErrorsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_add_favorite
    MicrosoftGraphAddFavoriteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_assign_license
    MicrosoftGraphAssignLicenseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_check_granted_permissions_for_app
    MicrosoftGraphCheckGrantedPermissionsForAppRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_check_member_groups
    MicrosoftGraphCheckMemberGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_check_member_objects
    MicrosoftGraphCheckMemberObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_member_groups
    MicrosoftGraphGetMemberGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_member_objects
    MicrosoftGraphGetMemberObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_remove_favorite
    MicrosoftGraphRemoveFavoriteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_renew
    MicrosoftGraphRenewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_reset_unseen_count
    MicrosoftGraphResetUnseenCountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_restore
    MicrosoftGraphRestoreRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_subscribe_by_mail
    MicrosoftGraphSubscribeByMailRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_unsubscribe_by_mail
    MicrosoftGraphUnsubscribeByMailRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_validate_properties
    MicrosoftGraphValidatePropertiesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def onenote
    OnenoteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def owners
    OwnersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def permission_grants
    PermissionGrantsRequestBuilder.new(@path_parameters, @request_adapter)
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
  def rejected_senders
    RejectedSendersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def settings
    SettingsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def sites
    SitesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def team
    TeamRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def threads
    ThreadsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def transitive_member_of
    TransitiveMemberOfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def transitive_members
    TransitiveMembersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Group)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Group)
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
  def patch(body : Group, request_configuration : RequestConfiguration? = nil) : Channel(Group)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Group)
  end

  private def to_patch_request_information(body : Group, request_configuration : RequestConfiguration?) : RequestInfo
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
    GroupIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
