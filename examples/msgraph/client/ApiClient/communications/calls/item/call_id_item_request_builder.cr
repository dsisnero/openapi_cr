require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./audioRoutingGroups/audio_routing_groups_request_builder"
require "./contentSharingSessions/content_sharing_sessions_request_builder"
require "./microsoftGraphAddlargegalleryview/microsoft_graph_add_large_gallery_view_request_builder"
require "./microsoftGraphAnswer/microsoft_graph_answer_request_builder"
require "./microsoftGraphCancelmediaprocessing/microsoft_graph_cancel_media_processing_request_builder"
require "./microsoftGraphChangescreensharingrole/microsoft_graph_change_screen_sharing_role_request_builder"
require "./microsoftGraphKeepalive/microsoft_graph_keep_alive_request_builder"
require "./participants/item/microsoftGraphMute/microsoft_graph_mute_request_builder"
require "./microsoftGraphPlayprompt/microsoft_graph_play_prompt_request_builder"
require "./microsoftGraphRecordresponse/microsoft_graph_record_response_request_builder"
require "./microsoftGraphRedirect/microsoft_graph_redirect_request_builder"
require "./microsoftGraphReject/microsoft_graph_reject_request_builder"
require "./microsoftGraphSubscribetotone/microsoft_graph_subscribe_to_tone_request_builder"
require "./microsoftGraphTransfer/microsoft_graph_transfer_request_builder"
require "./microsoftGraphUnmute/microsoft_graph_unmute_request_builder"
require "./microsoftGraphUpdaterecordingstatus/microsoft_graph_update_recording_status_request_builder"
require "./../../../users/item/onenote/operations/operations_request_builder"
require "./participants/participants_request_builder"


class CallIdItemRequestBuilder < BaseRequestBuilder
  def audio_routing_groups
    AudioRoutingGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def content_sharing_sessions
    ContentSharingSessionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_add_large_gallery_view
    MicrosoftGraphAddLargeGalleryViewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_answer
    MicrosoftGraphAnswerRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_cancel_media_processing
    MicrosoftGraphCancelMediaProcessingRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_change_screen_sharing_role
    MicrosoftGraphChangeScreenSharingRoleRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_keep_alive
    MicrosoftGraphKeepAliveRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_mute
    MicrosoftGraphMuteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_play_prompt
    MicrosoftGraphPlayPromptRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_record_response
    MicrosoftGraphRecordResponseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_redirect
    MicrosoftGraphRedirectRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_reject
    MicrosoftGraphRejectRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_subscribe_to_tone
    MicrosoftGraphSubscribeToToneRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_transfer
    MicrosoftGraphTransferRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_unmute
    MicrosoftGraphUnmuteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_update_recording_status
    MicrosoftGraphUpdateRecordingStatusRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def operations
    OperationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def participants
    ParticipantsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/communications/calls/{call%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Call)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Call)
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
  def patch(body : Call, request_configuration : RequestConfiguration? = nil) : Channel(Call)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Call)
  end

  private def to_patch_request_information(body : Call, request_configuration : RequestConfiguration?) : RequestInfo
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
    CallIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
