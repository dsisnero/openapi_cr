require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPlannerExternalReference
  include Serde::Auto

  @[JSON::Field(key: "alias")]
  property alias_escaped : String?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : IdentitySet?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "previewPriority")]
  property preview_priority : String?
  property type : String?
end
