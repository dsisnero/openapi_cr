require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases
require "./../base_request_builder"
require "./contacts/contacts_request_builder"
require "./drive/drive_request_builder"
require "./../models/user"


module Me
  class MeRequestBuilder < BaseRequestBuilder
    def contacts : Contacts::ContactsRequestBuilder
      Contacts::ContactsRequestBuilder.new(@path_parameters, @request_adapter)
    end
    def drive : Drive::DriveRequestBuilder
      Drive::DriveRequestBuilder.new(@path_parameters, @request_adapter)
    end
    getter url_template : String = "{+baseurl}/me"
    def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
      super(path_parameters, request_adapter)
    end
    # Get a user
    def get(request_configuration : RequestConfiguration? = nil) : Channel(Models::User)
      request_info = to_get_request_information(request_configuration)
      @request_adapter.send(request_info, Models::User)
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
    def with_url(raw_url : String) : MeRequestBuilder
      raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
      MeRequestBuilder.new(raw_url, @request_adapter)
    end
  end # class MeRequestBuilder
end # module Me
