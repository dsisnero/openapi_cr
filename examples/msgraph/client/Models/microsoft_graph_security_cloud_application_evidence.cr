require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityCloudApplicationEvidence < AlertEvidence
  include Serde::Auto

  @[JSON::Field(key: "appId")]
  property app_id : Int32?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "instanceId")]
  property instance_id : Int32?
  @[JSON::Field(key: "instanceName")]
  property instance_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "saasAppId")]
  property saas_app_id : Int32?
end
