require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBitLockerEncryptionMethod
  include Serde::Auto

end
