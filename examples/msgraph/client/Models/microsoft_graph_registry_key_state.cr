require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRegistryKeyState
  include Serde::Auto

  property hive : RegistryHive?
  property key : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "oldKey")]
  property old_key : String?
  @[JSON::Field(key: "oldValueData")]
  property old_value_data : String?
  @[JSON::Field(key: "oldValueName")]
  property old_value_name : String?
  property operation : RegistryOperation?
  @[JSON::Field(key: "processId")]
  property process_id : Int32?
  @[JSON::Field(key: "valueData")]
  property value_data : String?
  @[JSON::Field(key: "valueName")]
  property value_name : String?
  @[JSON::Field(key: "valueType")]
  property value_type : RegistryValueType?
end
