require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRequestSignatureVerification
  include Serde::Auto

  @[JSON::Field(key: "allowedWeakAlgorithms")]
  property allowed_weak_algorithms : WeakAlgorithms?
  @[JSON::Field(key: "isSignedRequestRequired")]
  property is_signed_request_required : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
