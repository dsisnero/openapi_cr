require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphSecureScoreControlProfile < Entity
  include Serde::Auto

  @[JSON::Field(key: "actionType")]
  property action_type : String?
  @[JSON::Field(key: "actionUrl")]
  property action_url : String?
  @[JSON::Field(key: "azureTenantId")]
  property azure_tenant_id : String?
  @[JSON::Field(key: "complianceInformation")]
  property compliance_information : ComplianceInformation?
  @[JSON::Field(key: "controlCategory")]
  property control_category : String?
  @[JSON::Field(key: "controlStateUpdates")]
  property control_state_updates : SecureScoreControlStateUpdate?
  property deprecated : Bool?
  @[JSON::Field(key: "implementationCost")]
  property implementation_cost : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "maxScore")]
  property max_score : ReferenceNumeric?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property rank : Int32?
  property remediation : String?
  @[JSON::Field(key: "remediationImpact")]
  property remediation_impact : String?
  property service : String?
  property threats : Array(String)?
  property tier : String?
  property title : String?
  @[JSON::Field(key: "userImpact")]
  property user_impact : String?
  @[JSON::Field(key: "vendorInformation")]
  property vendor_information : SecurityVendorInformation?
end
