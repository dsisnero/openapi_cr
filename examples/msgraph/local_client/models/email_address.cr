require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

module Models
  class EmailAddress
    include Serde::Auto

    property address : String?
    property name : String?

    def initialize(
      *,
      @address : String | Nil = nil,
      @name : String | Nil = nil,
      )
    end
  end # class EmailAddress
end # module Models
