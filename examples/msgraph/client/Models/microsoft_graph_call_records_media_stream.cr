require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphCallRecordsMediaStream
  include Serde::Auto

  @[JSON::Field(key: "audioCodec")]
  property audio_codec : AudioCodec?
  @[JSON::Field(key: "averageAudioDegradation")]
  property average_audio_degradation : ReferenceNumeric?
  @[JSON::Field(key: "averageAudioNetworkJitter")]
  property average_audio_network_jitter : String?
  @[JSON::Field(key: "averageBandwidthEstimate")]
  property average_bandwidth_estimate : Int32?
  @[JSON::Field(key: "averageJitter")]
  property average_jitter : String?
  @[JSON::Field(key: "averagePacketLossRate")]
  property average_packet_loss_rate : ReferenceNumeric?
  @[JSON::Field(key: "averageRatioOfConcealedSamples")]
  property average_ratio_of_concealed_samples : ReferenceNumeric?
  @[JSON::Field(key: "averageReceivedFrameRate")]
  property average_received_frame_rate : ReferenceNumeric?
  @[JSON::Field(key: "averageRoundTripTime")]
  property average_round_trip_time : String?
  @[JSON::Field(key: "averageVideoFrameLossPercentage")]
  property average_video_frame_loss_percentage : ReferenceNumeric?
  @[JSON::Field(key: "averageVideoFrameRate")]
  property average_video_frame_rate : ReferenceNumeric?
  @[JSON::Field(key: "averageVideoPacketLossRate")]
  property average_video_packet_loss_rate : ReferenceNumeric?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "lowFrameRateRatio")]
  property low_frame_rate_ratio : ReferenceNumeric?
  @[JSON::Field(key: "lowVideoProcessingCapabilityRatio")]
  property low_video_processing_capability_ratio : ReferenceNumeric?
  @[JSON::Field(key: "maxAudioNetworkJitter")]
  property max_audio_network_jitter : String?
  @[JSON::Field(key: "maxJitter")]
  property max_jitter : String?
  @[JSON::Field(key: "maxPacketLossRate")]
  property max_packet_loss_rate : ReferenceNumeric?
  @[JSON::Field(key: "maxRatioOfConcealedSamples")]
  property max_ratio_of_concealed_samples : ReferenceNumeric?
  @[JSON::Field(key: "maxRoundTripTime")]
  property max_round_trip_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "packetUtilization")]
  property packet_utilization : Int32?
  @[JSON::Field(key: "postForwardErrorCorrectionPacketLossRate")]
  property post_forward_error_correction_packet_loss_rate : ReferenceNumeric?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  @[JSON::Field(key: "streamDirection")]
  property stream_direction : MediaStreamDirection?
  @[JSON::Field(key: "streamId")]
  property stream_id : String?
  @[JSON::Field(key: "videoCodec")]
  property video_codec : VideoCodec?
  @[JSON::Field(key: "wasMediaBypassed")]
  property was_media_bypassed : Bool?
end
