require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAppConfigurationSettingItem
  include Serde::Auto

  @[JSON::Field(key: "appConfigKey")]
  property app_config_key : String?
  @[JSON::Field(key: "appConfigKeyType")]
  property app_config_key_type : MdmAppConfigKeyType?
  @[JSON::Field(key: "appConfigKeyValue")]
  property app_config_key_value : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
