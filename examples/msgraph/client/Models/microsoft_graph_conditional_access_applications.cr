require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphConditionalAccessApplications
  include Serde::Auto

  @[JSON::Field(key: "excludeApplications")]
  property exclude_applications : Array(String)?
  @[JSON::Field(key: "includeApplications")]
  property include_applications : Array(String)?
  @[JSON::Field(key: "includeAuthenticationContextClassReferences")]
  property include_authentication_context_class_references : Array(String)?
  @[JSON::Field(key: "includeUserActions")]
  property include_user_actions : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
