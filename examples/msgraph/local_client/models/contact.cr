require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

module Models
  class Contact
    include Serde::Auto

    @[Serde::Field(key: "businessPhones")]
    property business_phones : Array(String)?
    @[Serde::Field(key: "displayName")]
    property display_name : String?
    @[Serde::Field(key: "emailAddresses")]
    property email_addresses : Array(EmailAddress)?
    @[Serde::Field(key: "givenName")]
    property given_name : String?
    @[Serde::Field(key: "homePhones")]
    property home_phones : Array(String)?
    property id : String?
    @[Serde::Field(key: "middleName")]
    property middle_name : String?
    @[Serde::Field(key: "mobilePhone")]
    property mobile_phone : String?
    property surname : String?

    def initialize(
      *,
      @business_phones : Array(String) | Nil = [] of String,
      @display_name : String | Nil = nil,
      @email_addresses : Array(EmailAddress) | Nil = [] of EmailAddress,
      @given_name : String | Nil = nil,
      @home_phones : Array(String) | Nil = [] of String,
      @id : String | Nil = nil,
      @middle_name : String | Nil = nil,
      @mobile_phone : String | Nil = nil,
      @surname : String | Nil = nil,
      )
    end
  end # class Contact
end # module Models
