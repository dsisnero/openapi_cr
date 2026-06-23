require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRecentNotebookLinks
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "oneNoteClientUrl")]
  property one_note_client_url : ExternalLink?
  @[JSON::Field(key: "oneNoteWebUrl")]
  property one_note_web_url : ExternalLink?
end
