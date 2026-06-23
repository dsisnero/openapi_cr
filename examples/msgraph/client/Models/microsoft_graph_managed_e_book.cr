require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedEBook < Entity
  include Serde::Auto

  property assignments : Array(JSON::Any)?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "deviceStates")]
  property device_states : Array(JSON::Any)?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "informationUrl")]
  property information_url : String?
  @[JSON::Field(key: "installSummary")]
  property install_summary : EBookInstallSummary?
  @[JSON::Field(key: "largeCover")]
  property large_cover : MimeContent?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "privacyInformationUrl")]
  property privacy_information_url : String?
  @[JSON::Field(key: "publishedDateTime")]
  property published_date_time : String?
  property publisher : String?
  @[JSON::Field(key: "userStateSummary")]
  property user_state_summary : Array(JSON::Any)?
end
