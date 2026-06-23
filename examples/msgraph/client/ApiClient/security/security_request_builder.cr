require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./../reports/security/microsoftGraphGetattacksimulationrepeatoffenders/microsoft_graph_get_attack_simulation_repeat_offenders_request_builder"
require "./../reports/security/microsoftGraphGetattacksimulationsimulationusercoverage/microsoft_graph_get_attack_simulation_simulation_user_coverage_request_builder"
require "./../reports/security/microsoftGraphGetattacksimulationtrainingusercoverage/microsoft_graph_get_attack_simulation_training_user_coverage_request_builder"


class SecurityRequestBuilder < BaseRequestBuilder
  def alerts
    AlertsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def alerts_v2
    AlertsV2RequestBuilder.new(@path_parameters, @request_adapter)
  end
  def attack_simulation
    AttackSimulationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def cases
    CasesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def incidents
    IncidentsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_security_run_hunting_query
    MicrosoftGraphSecurityRunHuntingQueryRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def secure_score_control_profiles
    SecureScoreControlProfilesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def secure_scores
    SecureScoresRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/security{?%24expand,%24select}"
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Security)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Security)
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
  def patch(body : Security, request_configuration : RequestConfiguration? = nil) : Channel(Security)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Security)
  end

  private def to_patch_request_information(body : Security, request_configuration : RequestConfiguration?) : RequestInfo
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
    SecurityRequestBuilder.new(raw_url, @request_adapter)
  end
end
