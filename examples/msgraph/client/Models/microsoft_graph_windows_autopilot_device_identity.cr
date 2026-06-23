require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWindowsAutopilotDeviceIdentity < Entity
  include Serde::Auto

  @[JSON::Field(key: "addressableUserName")]
  property addressable_user_name : String?
  @[JSON::Field(key: "azureActiveDirectoryDeviceId")]
  property azure_active_directory_device_id : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "enrollmentState")]
  property enrollment_state : EnrollmentState?
  @[JSON::Field(key: "groupTag")]
  property group_tag : String?
  @[JSON::Field(key: "lastContactedDateTime")]
  property last_contacted_date_time : String?
  @[JSON::Field(key: "managedDeviceId")]
  property managed_device_id : String?
  property manufacturer : String?
  property model : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "productKey")]
  property product_key : String?
  @[JSON::Field(key: "purchaseOrderIdentifier")]
  property purchase_order_identifier : String?
  @[JSON::Field(key: "resourceName")]
  property resource_name : String?
  @[JSON::Field(key: "serialNumber")]
  property serial_number : String?
  @[JSON::Field(key: "skuNumber")]
  property sku_number : String?
  @[JSON::Field(key: "systemFamily")]
  property system_family : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
end
