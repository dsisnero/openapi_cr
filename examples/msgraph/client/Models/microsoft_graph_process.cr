require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphProcess
  include Serde::Auto

  @[JSON::Field(key: "accountName")]
  property account_name : String?
  @[JSON::Field(key: "commandLine")]
  property command_line : String?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "fileHash")]
  property file_hash : FileHash?
  @[JSON::Field(key: "integrityLevel")]
  property integrity_level : ProcessIntegrityLevel?
  @[JSON::Field(key: "isElevated")]
  property is_elevated : Bool?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "parentProcessCreatedDateTime")]
  property parent_process_created_date_time : String?
  @[JSON::Field(key: "parentProcessId")]
  property parent_process_id : Int32?
  @[JSON::Field(key: "parentProcessName")]
  property parent_process_name : String?
  property path : String?
  @[JSON::Field(key: "processId")]
  property process_id : Int32?
end
