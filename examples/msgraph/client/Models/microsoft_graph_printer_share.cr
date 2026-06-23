require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrinterShare < PrinterBase
  include Serde::Auto

  @[JSON::Field(key: "allowAllUsers")]
  property allow_all_users : Bool?
  @[JSON::Field(key: "allowedGroups")]
  property allowed_groups : Array(JSON::Any)?
  @[JSON::Field(key: "allowedUsers")]
  property allowed_users : Array(JSON::Any)?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property printer : Printer?
end
