require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPatternedRecurrence
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property pattern : RecurrencePattern?
  property range : RecurrenceRange?
end
