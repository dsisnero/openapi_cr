require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermsAndConditions < Entity
  include Serde::Auto

  @[JSON::Field(key: "acceptanceStatement")]
  property acceptance_statement : String?
  @[JSON::Field(key: "acceptanceStatuses")]
  property acceptance_statuses : Array(JSON::Any)?
  property assignments : Array(JSON::Any)?
  @[JSON::Field(key: "bodyText")]
  property body_text : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property title : String?
  property version : Int32?
end
