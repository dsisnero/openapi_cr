require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityEdiscoveryReviewTag < Tag
  include Serde::Auto

  @[JSON::Field(key: "childSelectability")]
  property child_selectability : ChildSelectability?
  @[JSON::Field(key: "childTags")]
  property child_tags : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property parent : EdiscoveryReviewTag?
end
