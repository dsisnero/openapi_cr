require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./../../users/item/todo/lists/item/tasks/item/extensions/extensions_request_builder"
require "./../../users/item/memberOf/member_of_request_builder"
require "./../../users/item/microsoftGraphCheckmembergroups/microsoft_graph_check_member_groups_request_builder"
require "./../../users/item/microsoftGraphCheckmemberobjects/microsoft_graph_check_member_objects_request_builder"
require "./../../users/item/microsoftGraphGetmembergroups/microsoft_graph_get_member_groups_request_builder"
require "./../../users/item/microsoftGraphGetmemberobjects/microsoft_graph_get_member_objects_request_builder"
require "./../../users/item/microsoftGraphRestore/microsoft_graph_restore_request_builder"
require "./registeredOwners/registered_owners_request_builder"
require "./registeredUsers/registered_users_request_builder"
require "./../../users/item/transitiveMemberOf/transitive_member_of_request_builder"


class DeviceIdItemRequestBuilder < BaseRequestBuilder
  def extensions
    ExtensionsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def member_of
    MemberOfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_check_member_groups
    MicrosoftGraphCheckMemberGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_check_member_objects
    MicrosoftGraphCheckMemberObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_member_groups
    MicrosoftGraphGetMemberGroupsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_get_member_objects
    MicrosoftGraphGetMemberObjectsRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def microsoft_graph_restore
    MicrosoftGraphRestoreRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def registered_owners
    RegisteredOwnersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def registered_users
    RegisteredUsersRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def transitive_member_of
    TransitiveMemberOfRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter url_template : String = "{+baseurl}/devices/{device%2Did}{?%24expand,%24select}"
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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(Device)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, Device)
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
  def patch(body : Device, request_configuration : RequestConfiguration? = nil) : Channel(Device)
    raise ArgumentError.new("body cannot be nil") if body.nil?
    request_info = to_patch_request_information(body, request_configuration)
    @request_adapter.send(request_info, Device)
  end

  private def to_patch_request_information(body : Device, request_configuration : RequestConfiguration?) : RequestInfo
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
    DeviceIdItemRequestBuilder.new(raw_url, @request_adapter)
  end
end
