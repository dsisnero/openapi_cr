require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./items/items_request_builder"


module Drives
  module Item
    class DriveIdItemRequestBuilder < BaseRequestBuilder
      def items : Items::ItemsRequestBuilder
        Items::ItemsRequestBuilder.new(@path_parameters, @request_adapter)
      end
      getter url_template : String = "{+baseurl}/drives/{drive%2Did}"
      def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
        super(path_parameters, request_adapter)
      end
      def with_url(raw_url : String) : DriveIdItemRequestBuilder
        raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
        DriveIdItemRequestBuilder.new(raw_url, @request_adapter)
      end
    end # class DriveIdItemRequestBuilder
  end # module Item
end # module Drives
