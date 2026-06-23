require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCalendarPermission < Entity
  include Serde::Auto

  @[JSON::Field(key: "allowedRoles")]
  property allowed_roles : CalendarRoleType?
  @[JSON::Field(key: "emailAddress")]
  property email_address : EmailAddress?
  @[JSON::Field(key: "isInsideOrganization")]
  property is_inside_organization : Bool?
  @[JSON::Field(key: "isRemovable")]
  property is_removable : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property role : CalendarRoleType?
end
