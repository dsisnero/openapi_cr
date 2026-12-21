require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases
require "./../../base_request_builder"
require "./../../models/drive"


module Me
  module Drive
    class DriveRequestBuilder < BaseRequestBuilder
      getter url_template : String = "{+baseurl}/me/drive"
      def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
        super(path_parameters, request_adapter)
      end
      # Get Drive
      def get(request_configuration : RequestConfiguration? = nil) : Channel(Models::Drive)
        request_info = to_get_request_information(request_configuration)
        @request_adapter.send(request_info, Models::Drive)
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
      def with_url(raw_url : String) : DriveRequestBuilder
        raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
        DriveRequestBuilder.new(raw_url, @request_adapter)
      end
    end # class DriveRequestBuilder
  end # module Drive
end # module Me
