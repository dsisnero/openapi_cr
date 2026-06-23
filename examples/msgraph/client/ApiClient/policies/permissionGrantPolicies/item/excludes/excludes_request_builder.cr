require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../base_request_builder"
require "./../../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../includes/item/permission_grant_condition_set_id_item_request_builder"


class ExcludesRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/policies/permissionGrantPolicies/{permissionGrantPolicy%2Did}/excludes{?%24expand,%24orderby,%24select}"
  def [](permissionGrantConditionSet_id : String) : PermissionGrantConditionSetIdItemRequestBuilder
    PermissionGrantConditionSetIdItemRequestBuilder.new(
      @path_parameters.merge({"permissionGrantConditionSet_id" => permissionGrantConditionSet_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(PermissionGrantConditionSetCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, PermissionGrantConditionSetCollectionResponse)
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
  def post(body : PermissionGrantConditionSet, request_configuration : RequestConfiguration? = nil) : Channel(PermissionGrantConditionSet)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, PermissionGrantConditionSet)
  end

  private def to_post_request_information(body : PermissionGrantConditionSet, request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "POST",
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
    ExcludesRequestBuilder.new(raw_url, @request_adapter)
  end
end
