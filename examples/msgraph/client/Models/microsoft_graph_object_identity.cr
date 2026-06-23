require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphObjectIdentity
  include Serde::Auto

  property issuer : String?
  @[JSON::Field(key: "issuerAssignedId")]
  property issuer_assigned_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "signInType")]
  property sign_in_type : String?
end
