require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationAssignment < Entity
  include Serde::Auto

  @[JSON::Field(key: "addToCalendarAction")]
  property add_to_calendar_action : EducationAddToCalendarOptions?
  @[JSON::Field(key: "addedStudentAction")]
  property added_student_action : EducationAddedStudentAction?
  @[JSON::Field(key: "allowLateSubmissions")]
  property allow_late_submissions : Bool?
  @[JSON::Field(key: "allowStudentsToAddResourcesToSubmission")]
  property allow_students_to_add_resources_to_submission : Bool?
  @[JSON::Field(key: "assignDateTime")]
  property assign_date_time : String?
  @[JSON::Field(key: "assignTo")]
  property assign_to : EducationAssignmentRecipient?
  @[JSON::Field(key: "assignedDateTime")]
  property assigned_date_time : String?
  property categories : Array(JSON::Any)?
  @[JSON::Field(key: "classId")]
  property class_id : String?
  @[JSON::Field(key: "closeDateTime")]
  property close_date_time : String?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "dueDateTime")]
  property due_date_time : String?
  @[JSON::Field(key: "feedbackResourcesFolderUrl")]
  property feedback_resources_folder_url : String?
  property grading : EducationAssignmentGradeType?
  property instructions : EducationItemBody?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : IdentitySet?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "notificationChannelUrl")]
  property notification_channel_url : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property resources : Array(JSON::Any)?
  @[JSON::Field(key: "resourcesFolderUrl")]
  property resources_folder_url : String?
  property rubric : EducationRubric?
  property status : EducationAssignmentStatus?
  property submissions : Array(JSON::Any)?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
