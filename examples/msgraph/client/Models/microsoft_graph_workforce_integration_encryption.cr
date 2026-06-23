require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkforceIntegrationEncryption
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property protocol : WorkforceIntegrationEncryptionProtocol?
  property secret : String?
end
