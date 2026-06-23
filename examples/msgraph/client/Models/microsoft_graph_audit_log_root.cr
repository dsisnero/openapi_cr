require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAuditLogRoot < Entity
  include Serde::Auto

  @[JSON::Field(key: "directoryAudits")]
  property directory_audits : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property provisioning : Array(JSON::Any)?
  @[JSON::Field(key: "signIns")]
  property sign_ins : Array(JSON::Any)?
end
