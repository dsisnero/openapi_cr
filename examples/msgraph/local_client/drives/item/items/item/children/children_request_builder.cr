require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases
require "./query_parameters"

require "./../../../../../base_request_builder"
require "./../../../../../models/drive_item_collection_response"
require "./children_request_builder_get_query_parameters"


module Drives
  module Item
    module Items
      module Item
        module Children
          class ChildrenRequestBuilder < BaseRequestBuilder
            getter url_template : String = "{+baseurl}/drives/{drive%2Did}/items/{driveItem%2Did}/children{?%24orderby,%24top}"
            def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
              super(path_parameters, request_adapter)
            end
            # List children of a driveItem
            def get(request_configuration : RequestConfiguration? = nil) : Channel(Models::DriveItemCollectionResponse)
              request_info = to_get_request_information(request_configuration)
              @request_adapter.send(request_info, Models::DriveItemCollectionResponse)
            end

            private def to_get_request_information(request_configuration : RequestConfiguration?) : RequestInfo
              request_info = RequestInfo.new(
                http_method: "GET",
                url_template: @url_template,
                path_parameters: @path_parameters,
                options: request_configuration.try(&.options) || [] of RequestOption
              )
              request_configuration.try(&.headers).try do |headers|
                headers.each { |key, value| request_info.add_header(key, value) }
              end
              unless request_info.contains_header?("Accept")
                request_info.add_header("Accept", "application/json")
              end
              request_info.query_parameters = request_configuration.try(&.query_parameters_hash)
              request_info
            end
            def with_url(raw_url : String) : ChildrenRequestBuilder
              raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
              ChildrenRequestBuilder.new(raw_url, @request_adapter)
            end
          end # class ChildrenRequestBuilder
        end # module Children
      end # module Item
    end # module Items
  end # module Item
end # module Drives
