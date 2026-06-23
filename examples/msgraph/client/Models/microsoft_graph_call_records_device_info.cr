require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphCallRecordsDeviceInfo
  include Serde::Auto

  @[JSON::Field(key: "captureDeviceDriver")]
  property capture_device_driver : String?
  @[JSON::Field(key: "captureDeviceName")]
  property capture_device_name : String?
  @[JSON::Field(key: "captureNotFunctioningEventRatio")]
  property capture_not_functioning_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "cpuInsufficentEventRatio")]
  property cpu_insufficent_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "deviceClippingEventRatio")]
  property device_clipping_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "deviceGlitchEventRatio")]
  property device_glitch_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "howlingEventCount")]
  property howling_event_count : Int32?
  @[JSON::Field(key: "initialSignalLevelRootMeanSquare")]
  property initial_signal_level_root_mean_square : ReferenceNumeric?
  @[JSON::Field(key: "lowSpeechLevelEventRatio")]
  property low_speech_level_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "lowSpeechToNoiseEventRatio")]
  property low_speech_to_noise_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "micGlitchRate")]
  property mic_glitch_rate : ReferenceNumeric?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "receivedNoiseLevel")]
  property received_noise_level : Int32?
  @[JSON::Field(key: "receivedSignalLevel")]
  property received_signal_level : Int32?
  @[JSON::Field(key: "renderDeviceDriver")]
  property render_device_driver : String?
  @[JSON::Field(key: "renderDeviceName")]
  property render_device_name : String?
  @[JSON::Field(key: "renderMuteEventRatio")]
  property render_mute_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "renderNotFunctioningEventRatio")]
  property render_not_functioning_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "renderZeroVolumeEventRatio")]
  property render_zero_volume_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "sentNoiseLevel")]
  property sent_noise_level : Int32?
  @[JSON::Field(key: "sentSignalLevel")]
  property sent_signal_level : Int32?
  @[JSON::Field(key: "speakerGlitchRate")]
  property speaker_glitch_rate : ReferenceNumeric?
end
