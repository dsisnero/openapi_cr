require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationSubmission < Entity
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property outcomes : Array(JSON::Any)?
  @[JSON::Field(key: "reassignedBy")]
  property reassigned_by : IdentitySet?
  @[JSON::Field(key: "reassignedDateTime")]
  property reassigned_date_time : String?
  property recipient : EducationSubmissionRecipient?
  property resources : Array(JSON::Any)?
  @[JSON::Field(key: "resourcesFolderUrl")]
  property resources_folder_url : String?
  @[JSON::Field(key: "returnedBy")]
  property returned_by : IdentitySet?
  @[JSON::Field(key: "returnedDateTime")]
  property returned_date_time : String?
  property status : EducationSubmissionStatus?
  @[JSON::Field(key: "submittedBy")]
  property submitted_by : IdentitySet?
  @[JSON::Field(key: "submittedDateTime")]
  property submitted_date_time : String?
  @[JSON::Field(key: "submittedResources")]
  property submitted_resources : Array(JSON::Any)?
  @[JSON::Field(key: "unsubmittedBy")]
  property unsubmitted_by : IdentitySet?
  @[JSON::Field(key: "unsubmittedDateTime")]
  property unsubmitted_date_time : String?
end
