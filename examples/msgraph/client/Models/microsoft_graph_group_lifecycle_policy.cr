require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphGroupLifecyclePolicy < Entity
  include Serde::Auto

  @[JSON::Field(key: "alternateNotificationEmails")]
  property alternate_notification_emails : String?
  @[JSON::Field(key: "groupLifetimeInDays")]
  property group_lifetime_in_days : Int32?
  @[JSON::Field(key: "managedGroupTypes")]
  property managed_group_types : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
