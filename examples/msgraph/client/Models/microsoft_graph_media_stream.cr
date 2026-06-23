require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMediaStream
  include Serde::Auto

  property direction : MediaDirection?
  property label : String?
  @[JSON::Field(key: "mediaType")]
  property media_type : Modality?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "serverMuted")]
  property server_muted : Bool?
  @[JSON::Field(key: "sourceId")]
  property source_id : String?
end
