require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChangeNotification
  include Serde::Auto

  @[JSON::Field(key: "changeType")]
  property change_type : ChangeType?
  @[JSON::Field(key: "clientState")]
  property client_state : String?
  @[JSON::Field(key: "encryptedContent")]
  property encrypted_content : ChangeNotificationEncryptedContent?
  property id : String?
  @[JSON::Field(key: "lifecycleEvent")]
  property lifecycle_event : LifecycleEventType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property resource : String?
  @[JSON::Field(key: "resourceData")]
  property resource_data : ResourceData?
  @[JSON::Field(key: "subscriptionExpirationDateTime")]
  property subscription_expiration_date_time : String?
  @[JSON::Field(key: "subscriptionId")]
  property subscription_id : String?
  @[JSON::Field(key: "tenantId")]
  property tenant_id : String?
end
