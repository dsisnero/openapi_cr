require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphContact < OutlookItem
  include Serde::Auto

  @[JSON::Field(key: "assistantName")]
  property assistant_name : String?
  property birthday : String?
  @[JSON::Field(key: "businessAddress")]
  property business_address : PhysicalAddress?
  @[JSON::Field(key: "businessHomePage")]
  property business_home_page : String?
  @[JSON::Field(key: "businessPhones")]
  property business_phones : Array(String)?
  property children : Array(String)?
  @[JSON::Field(key: "companyName")]
  property company_name : String?
  property department : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "emailAddresses")]
  property email_addresses : EmailAddress?
  property extensions : Array(JSON::Any)?
  @[JSON::Field(key: "fileAs")]
  property file_as : String?
  property generation : String?
  @[JSON::Field(key: "givenName")]
  property given_name : String?
  @[JSON::Field(key: "homeAddress")]
  property home_address : PhysicalAddress?
  @[JSON::Field(key: "homePhones")]
  property home_phones : Array(String)?
  @[JSON::Field(key: "imAddresses")]
  property im_addresses : Array(String)?
  property initials : String?
  @[JSON::Field(key: "jobTitle")]
  property job_title : String?
  property manager : String?
  @[JSON::Field(key: "middleName")]
  property middle_name : String?
  @[JSON::Field(key: "mobilePhone")]
  property mobile_phone : String?
  @[JSON::Field(key: "multiValueExtendedProperties")]
  property multi_value_extended_properties : Array(JSON::Any)?
  @[JSON::Field(key: "nickName")]
  property nick_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "officeLocation")]
  property office_location : String?
  @[JSON::Field(key: "otherAddress")]
  property other_address : PhysicalAddress?
  @[JSON::Field(key: "parentFolderId")]
  property parent_folder_id : String?
  @[JSON::Field(key: "personalNotes")]
  property personal_notes : String?
  property photo : ProfilePhoto?
  property profession : String?
  @[JSON::Field(key: "singleValueExtendedProperties")]
  property single_value_extended_properties : Array(JSON::Any)?
  @[JSON::Field(key: "spouseName")]
  property spouse_name : String?
  property surname : String?
  property title : String?
  @[JSON::Field(key: "yomiCompanyName")]
  property yomi_company_name : String?
  @[JSON::Field(key: "yomiGivenName")]
  property yomi_given_name : String?
  @[JSON::Field(key: "yomiSurname")]
  property yomi_surname : String?
end
