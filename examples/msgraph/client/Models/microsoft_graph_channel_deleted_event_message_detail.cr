require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphChannelDeletedEventMessageDetail < EventMessageDetail
  include Serde::Auto

  @[JSON::Field(key: "channelDisplayName")]
  property channel_display_name : String?
  @[JSON::Field(key: "channelId")]
  property channel_id : String?
  property initiator : IdentitySet?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
