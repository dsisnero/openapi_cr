require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphApplicationTemplate < Entity
  include Serde::Auto

  property categories : Array(String)?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "homePageUrl")]
  property home_page_url : String?
  @[JSON::Field(key: "logoUrl")]
  property logo_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property publisher : String?
  @[JSON::Field(key: "supportedProvisioningTypes")]
  property supported_provisioning_types : Array(String)?
  @[JSON::Field(key: "supportedSingleSignOnModes")]
  property supported_single_sign_on_modes : Array(String)?
end
