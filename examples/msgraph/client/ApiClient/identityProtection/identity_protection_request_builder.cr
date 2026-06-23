require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./riskDetections/risk_detections_request_builder"
require "./riskyServicePrincipals/risky_service_principals_request_builder"
require "./riskyUsers/risky_users_request_builder"
require "./servicePrincipalRiskDetections/service_principal_risk_detections_request_builder"


class IdentityProtectionRequestBuilder < BaseRequestBuilder
  def risk_detections
    RiskDetectionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def risky_service_principals
    RiskyServicePrincipalsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def risky_users
    RiskyUsersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def service_principal_risk_detections
    ServicePrincipalRiskDetectionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/identityProtection{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(IdentityProtectionRoot)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, IdentityProtectionRoot)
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
  def patch(body : IdentityProtectionRoot, request_configuration : RequestConfiguration? = nil) : Channel(IdentityProtectionRoot)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, IdentityProtectionRoot)
  end

  private def to_patch_request_information(body : IdentityProtectionRoot, request_configuration : RequestConfiguration?) : RequestInfo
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
    IdentityProtectionRequestBuilder.new(raw_url, @request_adapter)
  end
end
