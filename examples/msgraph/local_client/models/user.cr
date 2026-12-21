require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

module Models
  class User
    include Serde::Auto

    @[Serde::Field(key: "displayName")]
    property display_name : String?
    property id : String?
    property mail : String?
    @[Serde::Field(key: "userPrincipalName")]
    property user_principal_name : String?

    def initialize(
      *,
      @display_name : String | Nil = nil,
      @id : String | Nil = nil,
      @mail : String | Nil = nil,
      @user_principal_name : String | Nil = nil,
      )
    end
  end # class User
end # module Models
