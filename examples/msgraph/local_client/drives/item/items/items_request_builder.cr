require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases
require "./../../../base_request_builder"
require "./item/drive_item_id_item_request_builder"


module Drives
  module Item
    module Items
      class ItemsRequestBuilder < BaseRequestBuilder
        getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items"
        def [](driveItemId : String) : Item::DriveItemIdItemRequestBuilder
          Item::DriveItemIdItemRequestBuilder.new(
            @path_parameters.merge({"driveItem%2Did" => driveItemId}),
            @request_adapter
          )
        end
        def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
          super(path_parameters, request_adapter)
        end
        def with_url(raw_url : String) : ItemsRequestBuilder
          raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
          ItemsRequestBuilder.new(raw_url, @request_adapter)
        end
      end # class ItemsRequestBuilder
    end # module Items
  end # module Item
end # module Drives
