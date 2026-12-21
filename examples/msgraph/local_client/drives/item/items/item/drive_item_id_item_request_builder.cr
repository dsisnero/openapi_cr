require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases
require "./../../../../base_request_builder"
require "./children/children_request_builder"


module Drives
  module Item
    module Items
      module Item
        class DriveItemIdItemRequestBuilder < BaseRequestBuilder
          def children : Children::ChildrenRequestBuilder
            Children::ChildrenRequestBuilder.new(@path_parameters, @request_adapter)
          end
          getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}"
          def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
            super(path_parameters, request_adapter)
          end
          def with_url(raw_url : String) : DriveItemIdItemRequestBuilder
            raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
            DriveItemIdItemRequestBuilder.new(raw_url, @request_adapter)
          end
        end # class DriveItemIdItemRequestBuilder
      end # module Item
    end # module Items
  end # module Item
end # module Drives
