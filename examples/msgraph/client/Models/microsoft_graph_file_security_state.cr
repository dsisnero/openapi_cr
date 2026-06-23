require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphFileSecurityState
  include Serde::Auto

  @[JSON::Field(key: "fileHash")]
  property file_hash : FileHash?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property path : String?
  @[JSON::Field(key: "riskScore")]
  property risk_score : String?
end
