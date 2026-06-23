require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserConsentRequest < Request
  include Serde::Auto

  property approval : Approval?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property reason : String?
end
