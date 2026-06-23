require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../base_request_builder"
require "./contactedReviewers/contacted_reviewers_request_builder"
require "./stages/item/decisions/decisions_request_builder"
require "./microsoftGraphAcceptrecommendations/microsoft_graph_accept_recommendations_request_builder"
require "./microsoftGraphApplydecisions/microsoft_graph_apply_decisions_request_builder"
require "./microsoftGraphBatchrecorddecisions/microsoft_graph_batch_record_decisions_request_builder"
require "./microsoftGraphResetdecisions/microsoft_graph_reset_decisions_request_builder"
require "./microsoftGraphSendreminder/microsoft_graph_send_reminder_request_builder"
require "./../../microsoftGraphStop/microsoft_graph_stop_request_builder"
require "./../../../../../entitlementManagement/accessPackageAssignmentApprovals/item/stages/stages_request_builder"


class AccessReviewInstanceIdItemRequestBuilder < BaseRequestBuilder
  def contacted_reviewers
    ContactedReviewersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def decisions
    DecisionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_accept_recommendations
    MicrosoftGraphAcceptRecommendationsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_apply_decisions
    MicrosoftGraphApplyDecisionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_batch_record_decisions
    MicrosoftGraphBatchRecordDecisionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_reset_decisions
    MicrosoftGraphResetDecisionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_send_reminder
    MicrosoftGraphSendReminderRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_stop
    MicrosoftGraphStopRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def stages
    StagesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/identityGovernance/accessReviews/definitions/{accessReviewScheduleDefinition%2Did}/instances/{accessReviewInstance%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(AccessReviewInstance)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, AccessReviewInstance)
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
  def patch(body : AccessReviewInstance, request_configuration : RequestConfiguration? = nil) : Channel(AccessReviewInstance)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, AccessReviewInstance)
  end

  private def to_patch_request_information(body : AccessReviewInstance, request_configuration : RequestConfiguration?) : RequestInfo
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
    AccessReviewInstanceIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
