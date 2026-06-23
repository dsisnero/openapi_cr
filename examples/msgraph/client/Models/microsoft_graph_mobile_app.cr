require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMobileApp < Entity
  include Serde::Auto

  property assignments : Array(JSON::Any)?
  property categories : Array(JSON::Any)?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  property developer : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "informationUrl")]
  property information_url : String?
  @[JSON::Field(key: "isFeatured")]
  property is_featured : Bool?
  @[JSON::Field(key: "largeIcon")]
  property large_icon : MimeContent?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  property notes : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property owner : String?
  @[JSON::Field(key: "privacyInformationUrl")]
  property privacy_information_url : String?
  property publisher : String?
  @[JSON::Field(key: "publishingState")]
  property publishing_state : MobileAppPublishingState?
end
