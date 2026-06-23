require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./accessReviews/access_reviews_request_builder"
require "./appConsent/app_consent_request_builder"
require "./../roleManagement/entitlementManagement/entitlement_management_request_builder"
require "./termsOfUse/terms_of_use_request_builder"


class IdentityGovernanceRequestBuilder < BaseRequestBuilder
  def access_reviews
    AccessReviewsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def app_consent
    AppConsentRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def entitlement_management
    EntitlementManagementRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def terms_of_use
    TermsOfUseRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/identityGovernance{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(IdentityGovernance)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, IdentityGovernance)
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
  def patch(body : IdentityGovernance, request_configuration : RequestConfiguration? = nil) : Channel(IdentityGovernance)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, IdentityGovernance)
  end

  private def to_patch_request_information(body : IdentityGovernance, request_configuration : RequestConfiguration?) : RequestInfo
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
    IdentityGovernanceRequestBuilder.new(raw_url, @request_adapter)
  end
end
