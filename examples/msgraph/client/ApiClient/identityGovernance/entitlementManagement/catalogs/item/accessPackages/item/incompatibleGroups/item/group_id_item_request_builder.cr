require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../base_request_builder"
require "./../../../../../../../../groups/item/acceptedSenders/accepted_senders_request_builder"
require "./../../../../../../../../users/item/appRoleAssignments/app_role_assignments_request_builder"
require "./../../../../../../../../users/item/events/item/instances/item/calendar/calendar_request_builder"
require "./../../../../../../../../users/item/calendars/item/calendarView/calendar_view_request_builder"
require "./../../../../../../../../groups/item/conversations/conversations_request_builder"
require "./../../../../../../../../groups/item/createdOnBehalfOf/created_on_behalf_of_request_builder"
require "./../../../../../../../../users/item/drive/drive_request_builder"
require "./../../../../../../../../users/item/drives/drives_request_builder"
require "./../../../../../../../../users/item/events/events_request_builder"
require "./../../../../../../../../users/item/todo/lists/item/tasks/item/extensions/extensions_request_builder"
require "./../../../../../../../../groups/item/groupLifecyclePolicies/group_lifecycle_policies_request_builder"
require "./../../../../../../../../users/item/memberOf/member_of_request_builder"
require "./../../../../../../../../users/item/joinedTeams/item/tags/item/members/members_request_builder"
require "./../../../../../../../../groups/item/membersWithLicenseErrors/members_with_license_errors_request_builder"
require "./../../../../../../../../groups/item/microsoftGraphAddfavorite/microsoft_graph_add_favorite_request_builder"
require "./../../../../../../../../users/item/microsoftGraphAssignlicense/microsoft_graph_assign_license_request_builder"
require "./../../../../../../../../groups/item/microsoftGraphCheckgrantedpermissionsforapp/microsoft_graph_check_granted_permissions_for_app_request_builder"
require "./../../../../../../../../users/item/microsoftGraphCheckmembergroups/microsoft_graph_check_member_groups_request_builder"
require "./../../../../../../../../users/item/microsoftGraphCheckmemberobjects/microsoft_graph_check_member_objects_request_builder"
require "./../../../../../../../../users/item/microsoftGraphGetmembergroups/microsoft_graph_get_member_groups_request_builder"
require "./../../../../../../../../users/item/microsoftGraphGetmemberobjects/microsoft_graph_get_member_objects_request_builder"
require "./../../../../../../../../groups/item/microsoftGraphRemovefavorite/microsoft_graph_remove_favorite_request_builder"
require "./../../../../../../../../groups/item/microsoftGraphRenew/microsoft_graph_renew_request_builder"
require "./../../../../../../../../groups/item/microsoftGraphResetunseencount/microsoft_graph_reset_unseen_count_request_builder"
require "./../../../../../../../../users/item/microsoftGraphRestore/microsoft_graph_restore_request_builder"
require "./../../../../../../../../groups/item/microsoftGraphSubscribebymail/microsoft_graph_subscribe_by_mail_request_builder"
require "./../../../../../../../../groups/item/microsoftGraphUnsubscribebymail/microsoft_graph_unsubscribe_by_mail_request_builder"
require "./../../../../../../../../users/microsoftGraphValidateproperties/microsoft_graph_validate_properties_request_builder"
require "./../../../../../../../../users/item/onenote/onenote_request_builder"
require "./../../../../../../../../servicePrincipals/item/owners/owners_request_builder"
require "./../../../../../../../../permissionGrants/permission_grants_request_builder"
require "./../../../../../../../../users/item/photo/photo_request_builder"
require "./../../../../../../../../users/item/photos/photos_request_builder"
require "./../../../../../../../../users/item/planner/planner_request_builder"
require "./../../../../../../../../groups/item/rejectedSenders/rejected_senders_request_builder"
require "./../../../../../../../../users/item/settings/settings_request_builder"
require "./../../../../../../../../sites/item/sites/sites_request_builder"
require "./../../../../../../../../privacy/subjectRightsRequests/item/team/team_request_builder"
require "./../../../../../../../../groups/item/threads/threads_request_builder"
require "./../../../../../../../../users/item/transitiveMemberOf/transitive_member_of_request_builder"
require "./../../../../../../../../groups/item/transitiveMembers/transitive_members_request_builder"


class GroupIdItemRequestBuilder < BaseRequestBuilder
  def ref
    RefRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/identityGovernance/entitlementManagement/catalogs/{accessPackageCatalog%2Did}/accessPackages/{accessPackage%2Did}/incompatibleGroups/{group%2Did}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    GroupIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
