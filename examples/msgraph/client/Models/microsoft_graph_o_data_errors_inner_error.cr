require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphODataErrorsInnerError
  include Serde::Auto

  property clientminus_requestminus_id : String?
  @[JSON::Field(key: "Date")]
  property date : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property requestminus_id : String?
end
