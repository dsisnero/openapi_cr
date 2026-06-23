require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAccessReviewNotificationRecipientItem
  include Serde::Auto

  @[JSON::Field(key: "notificationRecipientScope")]
  property notification_recipient_scope : AccessReviewNotificationRecipientScope?
  @[JSON::Field(key: "notificationTemplateType")]
  property notification_template_type : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
