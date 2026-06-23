require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCallRecordsCallRecord < Entity
  include Serde::Auto

  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "joinWebUrl")]
  property join_web_url : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  property modalities : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property organizer : IdentitySet?
  property participants : IdentitySet?
  property sessions : Array(JSON::Any)?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  property type : CallType?
  property version : Int32?
end
