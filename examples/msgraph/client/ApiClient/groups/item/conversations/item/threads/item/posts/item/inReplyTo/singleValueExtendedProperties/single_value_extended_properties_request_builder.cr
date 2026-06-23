require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../../../../../../../../../base_request_builder"
require "./../../../../../../../../../../users/item/transitiveMemberOf/microsoftGraphUser/Count/count_request_builder"
require "./../../../../../../../../../../users/item/messages/item/singleValueExtendedProperties/item/single_value_legacy_extended_property_id_item_request_builder"


class SingleValueExtendedPropertiesRequestBuilder < BaseRequestBuilder
  def count
    CountRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/conversations/{conversation%2Did}/threads/{conversationThread%2Did}/posts/{post%2Did}/inReplyTo/singleValueExtendedProperties{?%24expand,%24orderby,%24select}"
  def [](singleValueLegacyExtendedProperty_id : String) : SingleValueLegacyExtendedPropertyIdItemRequestBuilder
    SingleValueLegacyExtendedPropertyIdItemRequestBuilder.new(
      @path_parameters.merge({"singleValueLegacyExtendedProperty_id" => singleValueLegacyExtendedProperty_id}),
      @request_adapter
    )
  end
  def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
    super(path_parameters, request_adapter)
  end
  def get(request_configuration : RequestConfiguration? = nil) : Channel(SingleValueLegacyExtendedPropertyCollectionResponse)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, SingleValueLegacyExtendedPropertyCollectionResponse)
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
  def post(body : SingleValueLegacyExtendedProperty, request_configuration : RequestConfiguration? = nil) : Channel(SingleValueLegacyExtendedProperty)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_post_request_information(body, request_configuration)
    @request_adapter.send(request_info, SingleValueLegacyExtendedProperty)
  end

  private def to_post_request_information(body : SingleValueLegacyExtendedProperty, request_configuration : RequestConfiguration?) : RequestInfo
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
    SingleValueExtendedPropertiesRequestBuilder.new(raw_url, @request_adapter)
  end
end
