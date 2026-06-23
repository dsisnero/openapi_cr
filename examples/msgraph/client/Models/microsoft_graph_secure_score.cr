require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphSecureScore < Entity
  include Serde::Auto

  @[JSON::Field(key: "activeUserCount")]
  property active_user_count : Int32?
  @[JSON::Field(key: "averageComparativeScores")]
  property average_comparative_scores : AverageComparativeScore?
  @[JSON::Field(key: "azureTenantId")]
  property azure_tenant_id : String?
  @[JSON::Field(key: "controlScores")]
  property control_scores : ControlScore?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "currentScore")]
  property current_score : ReferenceNumeric?
  @[JSON::Field(key: "enabledServices")]
  property enabled_services : Array(String)?
  @[JSON::Field(key: "licensedUserCount")]
  property licensed_user_count : Int32?
  @[JSON::Field(key: "maxScore")]
  property max_score : ReferenceNumeric?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "vendorInformation")]
  property vendor_information : SecurityVendorInformation?
end
