require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAttachment < Entity
  include Serde::Auto

  @[JSON::Field(key: "contentType")]
  property content_type : String?
  @[JSON::Field(key: "isInline")]
  property is_inline : Bool?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property size : Int32?
end
