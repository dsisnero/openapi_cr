require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./domainNameReferences/domain_name_references_request_builder"
require "./federationConfiguration/federation_configuration_request_builder"
require "./microsoftGraphForcedelete/microsoft_graph_force_delete_request_builder"
require "./microsoftGraphPromote/microsoft_graph_promote_request_builder"
require "./microsoftGraphVerify/microsoft_graph_verify_request_builder"
require "./serviceConfigurationRecords/service_configuration_records_request_builder"
require "./verificationDnsRecords/verification_dns_records_request_builder"


class DomainIdItemRequestBuilder < BaseRequestBuilder
  def domain_name_references
    DomainNameReferencesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def federation_configuration
    FederationConfigurationRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_force_delete
    MicrosoftGraphForceDeleteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_promote
    MicrosoftGraphPromoteRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_verify
    MicrosoftGraphVerifyRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def service_configuration_records
    ServiceConfigurationRecordsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/domains/{domain%2Did}{?%24expand,%24select}"
  def verification_dns_records
    VerificationDnsRecordsRequestBuilder.new(@path_parameters, @request_adapter)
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Domain)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Domain)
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
  def patch(body : Domain, request_configuration : RequestConfiguration? = nil) : Channel(Domain)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Domain)
  end

  private def to_patch_request_information(body : Domain, request_configuration : RequestConfiguration?) : RequestInfo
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
    DomainIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
