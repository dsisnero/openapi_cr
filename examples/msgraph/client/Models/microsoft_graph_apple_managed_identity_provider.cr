require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAppleManagedIdentityProvider < IdentityProviderBase
  include Serde::Auto

  @[JSON::Field(key: "certificateData")]
  property certificate_data : String?
  @[JSON::Field(key: "developerId")]
  property developer_id : String?
  @[JSON::Field(key: "keyId")]
  property key_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "serviceId")]
  property service_id : String?
end
