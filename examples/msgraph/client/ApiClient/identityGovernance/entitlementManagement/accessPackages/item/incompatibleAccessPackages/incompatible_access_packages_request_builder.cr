require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../base_request_builder"
require "./../../../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../../../users/item/manager/Ref/ref_request_builder"
require "./../../../catalogs/item/accessPackages/item/incompatibleAccessPackages/item/access_package_id1_item_request_builder"


class IncompatibleAccessPackagesRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def ref
    RefRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/identityGovernance/entitlementManagement/accessPackages/{accessPackage%2Did}/incompatibleAccessPackages{?%24expand,%24orderby,%24select}"
  def [](accessPackage_id1 : String) : AccessPackageId1ItemRequestBuilder
    AccessPackageId1ItemRequestBuilder.new(
      @path_parameters.merge({"accessPackage_id1" => accessPackage_id1}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(AccessPackageCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, AccessPackageCollectionResponse)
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
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    IncompatibleAccessPackagesRequestBuilder.new(raw_url, @request_adapter)
  end
end
