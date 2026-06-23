require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class ODataCountResponse
  include Serde::Auto

end
