require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

module Models
  class ContactCollectionResponse
    include Serde::Auto

    property value : Array(Contact)?

    def initialize(
      *,
      @value : Array(Contact) | Nil = [] of Contact,
      )
    end
  end # class ContactCollectionResponse
end # module Models
