require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBaseItem < Entity
  include Serde::Auto

  @[JSON::Field(key: "createdBy")]
  property created_by : IdentitySet?
  @[JSON::Field(key: "createdByUser")]
  property created_by_user : User?
  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  property description : String?
  @[JSON::Field(key: "eTag")]
  property e_tag : String?
  @[JSON::Field(key: "lastModifiedBy")]
  property last_modified_by : IdentitySet?
  @[JSON::Field(key: "lastModifiedByUser")]
  property last_modified_by_user : User?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  property name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "parentReference")]
  property parent_reference : ItemReference?
  @[JSON::Field(key: "webUrl")]
  property web_url : String?
end
