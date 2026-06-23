require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../base_request_builder"
require "./../../../../users/item/joinedTeams/item/allChannels/all_channels_request_builder"
require "./../../../../users/item/joinedTeams/item/channels/channels_request_builder"
require "./../../../../users/item/joinedTeams/item/group/group_request_builder"
require "./../../../../users/item/joinedTeams/item/incomingChannels/incoming_channels_request_builder"
require "./../../../../users/item/teamwork/installedApps/installed_apps_request_builder"
require "./../../../../users/item/joinedTeams/item/tags/item/members/members_request_builder"
require "./../../../../users/item/joinedTeams/item/microsoftGraphArchive/microsoft_graph_archive_request_builder"
require "./../../../../users/item/joinedTeams/item/microsoftGraphClone/microsoft_graph_clone_request_builder"
require "./../../../../users/item/joinedTeams/item/primaryChannel/microsoftGraphCompletemigration/microsoft_graph_complete_migration_request_builder"
require "./../../../../users/item/teamwork/microsoftGraphSendactivitynotification/microsoft_graph_send_activity_notification_request_builder"
require "./../../../../users/item/joinedTeams/item/microsoftGraphUnarchive/microsoft_graph_unarchive_request_builder"
require "./../../../../users/item/onenote/operations/operations_request_builder"
require "./../../../../users/item/photo/photo_request_builder"
require "./../../../../users/item/joinedTeams/item/primaryChannel/primary_channel_request_builder"
require "./../../../../users/item/joinedTeams/item/schedule/schedule_request_builder"
require "./../../../../users/item/joinedTeams/item/tags/tags_request_builder"
require "./../../../../users/item/joinedTeams/item/template/template_request_builder"


class TeamRequestBuilder < BaseRequestBuilder
  getter url_template : String = "{+baseurl}/privacy/subjectRightsRequests/{subjectRightsRequest%2Did}/team{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Team)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Team)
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
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    TeamRequestBuilder.new(raw_url, @request_adapter)
  end
end
