require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphNotificationMessageTemplate < Entity
  include Serde::Auto

  @[JSON::Field(key: "brandingOptions")]
  property branding_options : NotificationTemplateBrandingOptions?
  @[JSON::Field(key: "defaultLocale")]
  property default_locale : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "lastModifiedDateTime")]
  property last_modified_date_time : String?
  @[JSON::Field(key: "localizedNotificationMessages")]
  property localized_notification_messages : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "roleScopeTagIds")]
  property role_scope_tag_ids : Array(String)?
end
