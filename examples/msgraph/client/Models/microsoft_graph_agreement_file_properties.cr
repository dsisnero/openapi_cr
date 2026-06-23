require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAgreementFileProperties < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "fileData")]
  property file_data : AgreementFileData?
  @[JSON::Field(key: "fileName")]
  property file_name : String?
  @[JSON::Field(key: "isDefault")]
  property is_default : Bool?
  @[JSON::Field(key: "isMajorVersion")]
  property is_major_version : Bool?
  property language : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
