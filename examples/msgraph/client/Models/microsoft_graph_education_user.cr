require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphEducationUser < Entity
  include Serde::Auto

  @[JSON::Field(key: "accountEnabled")]
  property account_enabled : Bool?
  @[JSON::Field(key: "assignedLicenses")]
  property assigned_licenses : Array(JSON::Any)?
  @[JSON::Field(key: "assignedPlans")]
  property assigned_plans : Array(JSON::Any)?
  property assignments : Array(JSON::Any)?
  @[JSON::Field(key: "businessPhones")]
  property business_phones : Array(String)?
  property classes : Array(JSON::Any)?
  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  property department : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "externalSource")]
  property external_source : EducationExternalSource?
  @[JSON::Field(key: "externalSourceDetail")]
  property external_source_detail : String?
  @[JSON::Field(key: "givenName")]
  property given_name : String?
  property mail : String?
  @[JSON::Field(key: "mailNickname")]
  property mail_nickname : String?
  @[JSON::Field(key: "mailingAddress")]
  property mailing_address : PhysicalAddress?
  @[JSON::Field(key: "middleName")]
  property middle_name : String?
  @[JSON::Field(key: "mobilePhone")]
  property mobile_phone : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "officeLocation")]
  property office_location : String?
  @[JSON::Field(key: "onPremisesInfo")]
  property on_premises_info : EducationOnPremisesInfo?
  @[JSON::Field(key: "passwordPolicies")]
  property password_policies : String?
  @[JSON::Field(key: "passwordProfile")]
  property password_profile : PasswordProfile?
  @[JSON::Field(key: "preferredLanguage")]
  property preferred_language : String?
  @[JSON::Field(key: "primaryRole")]
  property primary_role : EducationUserRole?
  @[JSON::Field(key: "provisionedPlans")]
  property provisioned_plans : Array(JSON::Any)?
  @[JSON::Field(key: "refreshTokensValidFromDateTime")]
  property refresh_tokens_valid_from_date_time : String?
  @[JSON::Field(key: "relatedContacts")]
  property related_contacts : RelatedContact?
  @[JSON::Field(key: "residenceAddress")]
  property residence_address : PhysicalAddress?
  property rubrics : Array(JSON::Any)?
  property schools : Array(JSON::Any)?
  @[JSON::Field(key: "showInAddressList")]
  property show_in_address_list : Bool?
  property student : EducationStudent?
  property surname : String?
  @[JSON::Field(key: "taughtClasses")]
  property taught_classes : Array(JSON::Any)?
  property teacher : EducationTeacher?
  @[JSON::Field(key: "usageLocation")]
  property usage_location : String?
  property user : User?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
  @[JSON::Field(key: "userType")]
  property user_type : String?
end
