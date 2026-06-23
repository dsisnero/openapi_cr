require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSearchHit
  include Serde::Auto

  @[JSON::Field(key: "contentSource")]
  property content_source : String?
  @[JSON::Field(key: "hitId")]
  property hit_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property rank : Int32?
  property resource : Entity?
  @[JSON::Field(key: "resultTemplateId")]
  property result_template_id : String?
  property summary : String?
end
