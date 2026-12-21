require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases
require "./query_parameters"

require "./../../base_request_builder"
require "./../../models/contact_collection_response"
require "./../../models/contact"
require "./contacts_request_builder_get_query_parameters"


module Me
  module Contacts
    class ContactsRequestBuilder < BaseRequestBuilder
      getter url_template : String = "{+baseurl}/me/contacts{?%24orderby,%24top}"
      def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)
        super(path_parameters, request_adapter)
      end
      # List contacts
      def get(request_configuration : RequestConfiguration? = nil) : Channel(Models::ContactCollectionResponse)
        request_info = to_get_request_information(request_configuration)
        @request_adapter.send(request_info, Models::ContactCollectionResponse)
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
      # Create a contact
      def post(body : Models::Contact, request_configuration : RequestConfiguration? = nil) : Channel(Models::Contact)
        raise ArgumentError.new("body cannot be nil") if body.nil?
        request_info = to_post_request_information(body, request_configuration)
        @request_adapter.send(request_info, Models::Contact)
      end

      private def to_post_request_information(body : Models::Contact, request_configuration : RequestConfiguration?) : RequestInfo
        request_info = RequestInfo.new(
          http_method: "POST",
          url_template: @url_template,
          path_parameters: @path_parameters,
          options: request_configuration.try(&.options) || [] of RequestOption
        )
        request_configuration.try(&.headers).try do |headers|
          headers.each { |key, value| request_info.add_header(key, value) }
        end
        request_info.add_header("Content-Type", "application/json")
        request_info.body = body.to_json.to_slice
        unless request_info.contains_header?("Accept")
          request_info.add_header("Accept", "application/json")
        end
        request_info.query_parameters = request_configuration.try(&.query_parameters_hash)
        request_info
      end
      def with_url(raw_url : String) : ContactsRequestBuilder
        raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
        ContactsRequestBuilder.new(raw_url, @request_adapter)
      end
    end # class ContactsRequestBuilder
  end # module Contacts
end # module Me
