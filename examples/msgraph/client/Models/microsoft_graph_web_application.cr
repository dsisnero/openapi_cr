require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWebApplication
  include Serde::Auto

  @[JSON::Field(key: "homePageUrl")]
  property home_page_url : String?
  @[JSON::Field(key: "implicitGrantSettings")]
  property implicit_grant_settings : ImplicitGrantSettings?
  @[JSON::Field(key: "logoutUrl")]
  property logout_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "redirectUriSettings")]
  property redirect_uri_settings : Array(JSON::Any)?
  @[JSON::Field(key: "redirectUris")]
  property redirect_uris : Array(String)?
end
