require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTermStoreTermGroupScope
  include Serde::Auto

end
