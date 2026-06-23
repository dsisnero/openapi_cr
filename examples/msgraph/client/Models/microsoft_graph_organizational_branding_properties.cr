require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOrganizationalBrandingProperties < Entity
  include Serde::Auto

  @[JSON::Field(key: "backgroundColor")]
  property background_color : String?
  @[JSON::Field(key: "backgroundImage")]
  property background_image : Bytes?
  @[JSON::Field(key: "backgroundImageRelativeUrl")]
  property background_image_relative_url : String?
  @[JSON::Field(key: "bannerLogo")]
  property banner_logo : Bytes?
  @[JSON::Field(key: "bannerLogoRelativeUrl")]
  property banner_logo_relative_url : String?
  @[JSON::Field(key: "cdnList")]
  property cdn_list : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "signInPageText")]
  property sign_in_page_text : String?
  @[JSON::Field(key: "squareLogo")]
  property square_logo : Bytes?
  @[JSON::Field(key: "squareLogoRelativeUrl")]
  property square_logo_relative_url : String?
  @[JSON::Field(key: "usernameHintText")]
  property username_hint_text : String?
end
