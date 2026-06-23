require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../base_request_builder"
require "./../../../../users/item/todo/lists/item/tasks/item/attachmentSessions/item/content/content_request_builder"


class DriveItemIdItemRequestBuilder < BaseRequestBuilder
  def analytics
    AnalyticsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def children
    ChildrenRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def content
    ContentRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def list_item
    ListItemRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_checkin
    MicrosoftGraphCheckinRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_checkout
    MicrosoftGraphCheckoutRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_copy
    MicrosoftGraphCopyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_create_link
    MicrosoftGraphCreateLinkRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_create_upload_session
    MicrosoftGraphCreateUploadSessionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_delta
    MicrosoftGraphDeltaRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_follow
    MicrosoftGraphFollowRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_activities_by_interval
    MicrosoftGraphGetActivitiesByIntervalRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_invite
    MicrosoftGraphInviteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_preview
    MicrosoftGraphPreviewRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_restore
    MicrosoftGraphRestoreRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_unfollow
    MicrosoftGraphUnfollowRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_validate_permission
    MicrosoftGraphValidatePermissionRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_q
    MicrosoftGraphWithQRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_startdatetime_with_startdatetime_with_startdatetime
    MicrosoftGraphWithStartdatetimeWithStartdatetimeWithStartdatetimeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_with_token
    MicrosoftGraphWithTokenRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def permissions
    PermissionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def subscriptions
    SubscriptionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def thumbnails
    ThumbnailsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}{?%24expand,%24select}"
  def versions
    VersionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def workbook
    WorkbookRequestBuilder.new(@path_parameters, @request_adapter)
  end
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(DriveItem)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, DriveItem)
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
  def patch(body : DriveItem, request_configuration : RequestConfiguration? = nil) : Channel(DriveItem)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, DriveItem)
  end

  private def to_patch_request_information(body : DriveItem, request_configuration : RequestConfiguration?) : RequestInfo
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
    DriveItemIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
