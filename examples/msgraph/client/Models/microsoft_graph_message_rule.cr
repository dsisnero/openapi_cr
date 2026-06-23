require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMessageRule < Entity
  include Serde::Auto

  property actions : MessageRuleActions?
  property conditions : MessageRulePredicates?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property exceptions : MessageRulePredicates?
  @[JSON::Field(key: "hasError")]
  property has_error : Bool?
  @[JSON::Field(key: "isEnabled")]
  property is_enabled : Bool?
  @[JSON::Field(key: "isReadOnly")]
  property is_read_only : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property sequence : Int32?
end
