require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnenotePage < OnenoteEntitySchemaObjectModel
  include Serde::Auto

  property content : Bytes?
  @[JSON::Field(key: "contentUrl")]
  property content_url : String?
  @[JSON::Field(key: "createdByAppId")]
  property created_by_app_id : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  property level : Int32?
  property links : PageLinks?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property order : Int32?
  @[JSON::Field(key: "parentNotebook")]
  property parent_notebook : Notebook?
  @[JSON::Field(key: "parentSection")]
  property parent_section : OnenoteSection?
  property title : String?
  @[JSON::Field(key: "userTags")]
  property user_tags : Array(String)?
end
