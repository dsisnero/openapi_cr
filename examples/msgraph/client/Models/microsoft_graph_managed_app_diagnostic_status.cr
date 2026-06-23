require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphManagedAppDiagnosticStatus
  include Serde::Auto

  @[JSON::Field(key: "mitigationInstruction")]
  property mitigation_instruction : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property state : String?
  @[JSON::Field(key: "validationName")]
  property validation_name : String?
end
