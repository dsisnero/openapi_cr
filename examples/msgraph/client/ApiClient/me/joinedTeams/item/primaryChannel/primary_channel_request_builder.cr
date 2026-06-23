require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../base_request_builder"
require "./../../../../users/item/joinedTeams/item/primaryChannel/filesFolder/files_folder_request_builder"
require "./../../../../users/item/joinedTeams/item/tags/item/members/members_request_builder"
require "./../../../../users/item/messages/messages_request_builder"
require "./../../../../users/item/joinedTeams/item/primaryChannel/microsoftGraphCompletemigration/microsoft_graph_complete_migration_request_builder"
require "./../../../../users/item/joinedTeams/item/primaryChannel/microsoftGraphProvisionemail/microsoft_graph_provision_email_request_builder"
require "./../../../../users/item/joinedTeams/item/primaryChannel/microsoftGraphRemoveemail/microsoft_graph_remove_email_request_builder"
require "./../../../../users/item/joinedTeams/item/primaryChannel/microsoftGraphWithowithewiths/microsoft_graph_with_o_with_e_with_s_request_builder"
require "./../../../../users/item/joinedTeams/item/primaryChannel/sharedWithTeams/shared_with_teams_request_builder"
require "./../../../../users/item/joinedTeams/item/primaryChannel/tabs/tabs_request_builder"


class PrimaryChannelRequestBuilder < BaseRequestBuilder
  def files_folder
    FilesFolderRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def members
    MembersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def messages
    MessagesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_complete_migration
    MicrosoftGraphCompleteMigrationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_provision_email
    MicrosoftGraphProvisionEmailRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_remove_email
    MicrosoftGraphRemoveEmailRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_witho_withe_with_s
    MicrosoftGraphWithOWithEWithSRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def shared_with_teams
    SharedWithTeamsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def tabs
    TabsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/me/joinedTeams/{team%2Did}/primaryChannel{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Channel)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Channel)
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
  def patch(body : Channel, request_configuration : RequestConfiguration? = nil) : Channel(Channel)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Channel)
  end

  private def to_patch_request_information(body : Channel, request_configuration : RequestConfiguration?) : RequestInfo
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
    PrimaryChannelRequestBuilder.new(raw_url, @request_adapter)
  end
end
