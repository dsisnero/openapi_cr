require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPerson < Entity
  include Serde::Auto

  property birthday : String?
  @[JSON::Field(key: "companyName")]
  property company_name : String?
  property department : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "givenName")]
  property given_name : String?
  @[JSON::Field(key: "imAddress")]
  property im_address : String?
  @[JSON::Field(key: "isFavorite")]
  property is_favorite : Bool?
  @[JSON::Field(key: "jobTitle")]
  property job_title : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "officeLocation")]
  property office_location : String?
  @[JSON::Field(key: "personNotes")]
  property person_notes : String?
  @[JSON::Field(key: "personType")]
  property person_type : PersonType?
  property phones : Phone?
  @[JSON::Field(key: "postalAddresses")]
  property postal_addresses : Location?
  property profession : String?
  @[JSON::Field(key: "scoredEmailAddresses")]
  property scored_email_addresses : ScoredEmailAddress?
  property surname : String?
  @[JSON::Field(key: "userPrincipalName")]
  property user_principal_name : String?
  property websites : Website?
  @[JSON::Field(key: "yomiCompany")]
  property yomi_company : String?
end
