require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphUnifiedRoleManagementPolicyNotificationRule < UnifiedRoleManagementPolicyRule
  include Serde::Auto

  @[JSON::Field(key: "isDefaultRecipientsEnabled")]
  property is_default_recipients_enabled : Bool?
  @[JSON::Field(key: "notificationLevel")]
  property notification_level : String?
  @[JSON::Field(key: "notificationRecipients")]
  property notification_recipients : Array(String)?
  @[JSON::Field(key: "notificationType")]
  property notification_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recipientType")]
  property recipient_type : String?
end
