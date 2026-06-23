require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMobileAppContentFile < Entity
  include Serde::Auto

  @[JSON::Field(key: "azureStorageUri")]
  property azure_storage_uri : String?
  @[JSON::Field(key: "azureStorageUriExpirationDateTime")]
  property azure_storage_uri_expiration_date_time : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "isCommitted")]
  property is_committed : Bool?
  property manifest : Bytes?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property size : Int32?
  @[JSON::Field(key: "sizeEncrypted")]
  property size_encrypted : Int32?
  @[JSON::Field(key: "uploadState")]
  property upload_state : MobileAppContentFileUploadState?
end
