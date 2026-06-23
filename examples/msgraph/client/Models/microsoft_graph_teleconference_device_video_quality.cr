require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphTeleconferenceDeviceVideoQuality < TeleconferenceDeviceMediaQuality
  include Serde::Auto

  @[JSON::Field(key: "averageInboundBitRate")]
  property average_inbound_bit_rate : ReferenceNumeric?
  @[JSON::Field(key: "averageInboundFrameRate")]
  property average_inbound_frame_rate : ReferenceNumeric?
  @[JSON::Field(key: "averageOutboundBitRate")]
  property average_outbound_bit_rate : ReferenceNumeric?
  @[JSON::Field(key: "averageOutboundFrameRate")]
  property average_outbound_frame_rate : ReferenceNumeric?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
