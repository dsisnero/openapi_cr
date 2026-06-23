require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceManagementExportJob < Entity
  include Serde::Auto

  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  property filter : String?
  property format : DeviceManagementReportFileFormat?
  @[JSON::Field(key: "localizationType")]
  property localization_type : DeviceManagementExportJobLocalizationType?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "reportName")]
  property report_name : String?
  @[JSON::Field(key: "requestDateTime")]
  property request_date_time : String?
  @[JSON::Field(key: "select")]
  property select_escaped : Array(String)?
  @[JSON::Field(key: "snapshotId")]
  property snapshot_id : String?
  property status : DeviceManagementReportStatus?
  property url : String?
end
