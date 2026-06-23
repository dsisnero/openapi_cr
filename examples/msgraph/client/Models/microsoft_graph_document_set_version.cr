require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDocumentSetVersion < ListItemVersion
  include Serde::Auto

  property comment : String?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property items : DocumentSetVersionItem?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "shouldCaptureMinorVersion")]
  property should_capture_minor_version : Bool?
end
