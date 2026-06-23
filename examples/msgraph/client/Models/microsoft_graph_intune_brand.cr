require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIntuneBrand
  include Serde::Auto

  @[JSON::Field(key: "contactITEmailAddress")]
  property contactit_email_address : String?
  @[JSON::Field(key: "contactITName")]
  property contactit_name : String?
  @[JSON::Field(key: "contactITNotes")]
  property contactit_notes : String?
  @[JSON::Field(key: "contactITPhoneNumber")]
  property contactit_phone_number : String?
  @[JSON::Field(key: "darkBackgroundLogo")]
  property dark_background_logo : MimeContent?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lightBackgroundLogo")]
  property light_background_logo : MimeContent?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onlineSupportSiteName")]
  property online_support_site_name : String?
  @[JSON::Field(key: "onlineSupportSiteUrl")]
  property online_support_site_url : String?
  @[JSON::Field(key: "privacyUrl")]
  property privacy_url : String?
  @[JSON::Field(key: "showDisplayNameNextToLogo")]
  property show_display_name_next_to_logo : Bool?
  @[JSON::Field(key: "showLogo")]
  property show_logo : Bool?
  @[JSON::Field(key: "showNameNextToLogo")]
  property show_name_next_to_logo : Bool?
  @[JSON::Field(key: "themeColor")]
  property theme_color : RgbColor?
end
