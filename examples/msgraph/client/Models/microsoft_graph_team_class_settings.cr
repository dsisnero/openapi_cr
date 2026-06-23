require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeamClassSettings
  include Serde::Auto

  @[JSON::Field(key: "notifyGuardiansAboutAssignments")]
  property notify_guardians_about_assignments : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
