require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRecentNotebook
  include Serde::Auto

  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastAccessedTime")]
  property last_accessed_time : String?
  property links : RecentNotebookLinks?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "sourceService")]
  property source_service : OnenoteSourceService?
end
