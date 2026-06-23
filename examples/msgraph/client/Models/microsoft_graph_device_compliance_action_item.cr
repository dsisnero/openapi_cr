require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceComplianceActionItem < Entity
  include Serde::Auto

  @[JSON::Field(key: "actionType")]
  property action_type : DeviceComplianceActionType?
  @[JSON::Field(key: "gracePeriodHours")]
  property grace_period_hours : Int32?
  @[JSON::Field(key: "notificationMessageCCList")]
  property notification_messagecc_list : Array(String)?
  @[JSON::Field(key: "notificationTemplateId")]
  property notification_template_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
