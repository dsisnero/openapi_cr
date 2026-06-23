require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDocumentSet
  include Serde::Auto

  @[JSON::Field(key: "allowedContentTypes")]
  property allowed_content_types : ContentTypeInfo?
  @[JSON::Field(key: "defaultContents")]
  property default_contents : DocumentSetContent?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "propagateWelcomePageChanges")]
  property propagate_welcome_page_changes : Bool?
  @[JSON::Field(key: "sharedColumns")]
  property shared_columns : Array(JSON::Any)?
  @[JSON::Field(key: "shouldPrefixNameToFile")]
  property should_prefix_name_to_file : Bool?
  @[JSON::Field(key: "welcomePageColumns")]
  property welcome_page_columns : Array(JSON::Any)?
  @[JSON::Field(key: "welcomePageUrl")]
  property welcome_page_url : String?
end
