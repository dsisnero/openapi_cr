require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../base_request_builder"


class MicrosoftGraphGenerateDownloadUriRequestBuilder < BaseRequestBuilder
  getter url_template : String = "{+baseurl}/identityGovernance/accessReviews/historyDefinitions/{accessReviewHistoryDefinition%2Did}/instances/{accessReviewHistoryInstance%2Did}/microsoft.graph.generateDownloadUri"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def post(request_configuration : RequestConfiguration? = nil) : Channel(AccessReviewHistoryInstance)
    request_info = to_post_request_information(request_configuration)
    @request_adapter.send(request_info, AccessReviewHistoryInstance)
  end

  private def to_post_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "POST",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    MicrosoftGraphGenerateDownloadUriRequestBuilder.new(raw_url, @request_adapter)
  end
end
