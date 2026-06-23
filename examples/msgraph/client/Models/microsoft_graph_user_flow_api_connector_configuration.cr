require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUserFlowApiConnectorConfiguration
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "postAttributeCollection")]
  property post_attribute_collection : IdentityApiConnector?
  @[JSON::Field(key: "postFederationSignup")]
  property post_federation_signup : IdentityApiConnector?
end
