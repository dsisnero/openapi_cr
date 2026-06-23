require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSignInFrequencyAuthenticationType
  include Serde::Auto

end
