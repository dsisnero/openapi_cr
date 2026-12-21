require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases
require "./../base_request_builder"
require "./item/drive_id_item_request_builder"


module Drives
  class DrivesRequestBuilder < BaseRequestBuilder
    getter url_template : String = "{+baseurl}/drives"
    def [](driveId : String) : Item::DriveIdItemRequestBuilder
      Item::DriveIdItemRequestBuilder.new(
        @path_parameters.merge({"drive%2Did" => driveId}),
        @request_adapter
      )
    end
    def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
      super(path_parameters, request_adapter)
    end
    def with_url(raw_url : String) : DrivesRequestBuilder
      raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
      DrivesRequestBuilder.new(raw_url, @request_adapter)
    end
  end # class DrivesRequestBuilder
end # module Drives
