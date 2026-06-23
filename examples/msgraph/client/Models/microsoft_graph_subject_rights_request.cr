require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSubjectRightsRequest < Entity
  include Serde::Auto

  @[JSON::Field(key: "assignedTo")]
  property assigned_to : Identity?
  @[JSON::Field(key: "closedDateTime")]
  property closed_date_time : String?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "dataSubject")]
  property data_subject : DataSubject?
  @[JSON::Field(key: "dataSubjectType")]
  property data_subject_type : DataSubjectType?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property history : SubjectRightsRequestHistory?
  property insight : SubjectRightsRequestDetail?
  @[JSON::Field(key: "internalDueDateTime")]
  property internal_due_date_time : String?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : IdentitySet?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  property notes : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property regulations : Array(String)?
  property stages : SubjectRightsRequestStageDetail?
  property status : SubjectRightsRequestStatus?
  property team : Team?
  property type : SubjectRightsRequestType?
end
