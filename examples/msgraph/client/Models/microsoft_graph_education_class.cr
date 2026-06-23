require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationClass < Entity
  include Serde::Auto

  @[JSON::Field(key: "assignmentCategories")]
  property assignment_categories : Array(JSON::Any)?
  @[JSON::Field(key: "assignmentDefaults")]
  property assignment_defaults : EducationAssignmentDefaults?
  @[JSON::Field(key: "assignmentSettings")]
  property assignment_settings : EducationAssignmentSettings?
  property assignments : Array(JSON::Any)?
  @[JSON::Field(key: "classCode")]
  property class_code : String?
  property course : EducationCourse?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "externalId")]
  property external_id : String?
  @[JSON::Field(key: "externalName")]
  property external_name : String?
  @[JSON::Field(key: "externalSource")]
  property external_source : EducationExternalSource?
  @[JSON::Field(key: "externalSourceDetail")]
  property external_source_detail : String?
  property grade : String?
  property group : Group?
  @[JSON::Field(key: "mailNickname")]
  property mail_nickname : String?
  property members : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property schools : Array(JSON::Any)?
  property teachers : Array(JSON::Any)?
  property term : EducationTerm?
end
