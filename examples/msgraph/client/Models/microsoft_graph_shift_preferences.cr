require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphShiftPreferences < ChangeTrackedEntity
  include Serde::Auto

  property availability : ShiftAvailability?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
