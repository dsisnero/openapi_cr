require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../base_request_builder"
require "./../../../../../../users/item/assignments/item/submissions/item/microsoftGraphReassign/microsoft_graph_reassign_request_builder"
require "./../../../../../../users/item/assignments/item/submissions/item/microsoftGraphReturn/microsoft_graph_return_request_builder"
require "./../../../../../../users/item/assignments/item/submissions/item/microsoftGraphSetupresourcesfolder/microsoft_graph_set_up_resources_folder_request_builder"
require "./../../../../../../users/item/assignments/item/submissions/item/microsoftGraphSubmit/microsoft_graph_submit_request_builder"
require "./../../../../../../users/item/assignments/item/submissions/item/microsoftGraphUnsubmit/microsoft_graph_unsubmit_request_builder"
require "./../../../../../../users/item/assignments/item/submissions/item/outcomes/outcomes_request_builder"
require "./../../../../../../../users/item/onenote/resources/resources_request_builder"
require "./../../../../../../users/item/assignments/item/submissions/item/submittedResources/submitted_resources_request_builder"


class EducationSubmissionIdItemRequestBuilder < BaseRequestBuilder
  def microsoft_graph_reassign
    MicrosoftGraphReassignRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_return
    MicrosoftGraphReturnRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_set_up_resources_folder
    MicrosoftGraphSetUpResourcesFolderRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_submit
    MicrosoftGraphSubmitRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_unsubmit
    MicrosoftGraphUnsubmitRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def outcomes
    OutcomesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def resources
    ResourcesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def submitted_resources
    SubmittedResourcesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/education/classes/{educationClass%2Did}/assignments/{educationAssignment%2Did}/submissions/{educationSubmission%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(EducationSubmission)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, EducationSubmission)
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
  def patch(body : EducationSubmission, request_configuration : RequestConfiguration? = nil) : Channel(EducationSubmission)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, EducationSubmission)
  end

  private def to_patch_request_information(body : EducationSubmission, request_configuration : RequestConfiguration?) : RequestInfo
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
    EducationSubmissionIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
