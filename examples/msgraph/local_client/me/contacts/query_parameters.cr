require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

require "./contacts_request_builder_get_query_parameters"

module Me
  module Contacts
    def self.get_query_parameters : ContactsRequestBuilderGetQueryParameters
      ContactsRequestBuilderGetQueryParameters.new
    end

  end # module Contacts
end # module Me
