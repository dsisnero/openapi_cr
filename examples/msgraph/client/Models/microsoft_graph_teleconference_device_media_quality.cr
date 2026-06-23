require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphTeleconferenceDeviceMediaQuality
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.teleconferenceDeviceAudioQuality: microsoft.graph.teleconferenceDeviceAudioQuality, #microsoft.graph.teleconferenceDeviceScreenSharingQuality: microsoft.graph.teleconferenceDeviceScreenSharingQuality, #microsoft.graph.teleconferenceDeviceVideoQuality: microsoft.graph.teleconferenceDeviceVideoQuality}

  @[JSON::Field(key: "averageInboundJitter")]
  property average_inbound_jitter : String?
  @[JSON::Field(key: "averageInboundPacketLossRateInPercentage")]
  property average_inbound_packet_loss_rate_in_percentage : ReferenceNumeric?
  @[JSON::Field(key: "averageInboundRoundTripDelay")]
  property average_inbound_round_trip_delay : String?
  @[JSON::Field(key: "averageOutboundJitter")]
  property average_outbound_jitter : String?
  @[JSON::Field(key: "averageOutboundPacketLossRateInPercentage")]
  property average_outbound_packet_loss_rate_in_percentage : ReferenceNumeric?
  @[JSON::Field(key: "averageOutboundRoundTripDelay")]
  property average_outbound_round_trip_delay : String?
  @[JSON::Field(key: "channelIndex")]
  property channel_index : Int32?
  @[JSON::Field(key: "inboundPackets")]
  property inbound_packets : Int32?
  @[JSON::Field(key: "localPort")]
  property local_port : Int32?
  @[JSON::Field(key: "localIPAddress")]
  property localip_address : String?
  @[JSON::Field(key: "maximumInboundJitter")]
  property maximum_inbound_jitter : String?
  @[JSON::Field(key: "maximumInboundPacketLossRateInPercentage")]
  property maximum_inbound_packet_loss_rate_in_percentage : ReferenceNumeric?
  @[JSON::Field(key: "maximumInboundRoundTripDelay")]
  property maximum_inbound_round_trip_delay : String?
  @[JSON::Field(key: "maximumOutboundJitter")]
  property maximum_outbound_jitter : String?
  @[JSON::Field(key: "maximumOutboundPacketLossRateInPercentage")]
  property maximum_outbound_packet_loss_rate_in_percentage : ReferenceNumeric?
  @[JSON::Field(key: "maximumOutboundRoundTripDelay")]
  property maximum_outbound_round_trip_delay : String?
  @[JSON::Field(key: "mediaDuration")]
  property media_duration : String?
  @[JSON::Field(key: "networkLinkSpeedInBytes")]
  property network_link_speed_in_bytes : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "outboundPackets")]
  property outbound_packets : Int32?
  @[JSON::Field(key: "remotePort")]
  property remote_port : Int32?
  @[JSON::Field(key: "remoteIPAddress")]
  property remoteip_address : String?
end
