require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphVideo
  include Serde::Auto

  @[JSON::Field(key: "audioBitsPerSample")]
  property audio_bits_per_sample : Int32?
  @[JSON::Field(key: "audioChannels")]
  property audio_channels : Int32?
  @[JSON::Field(key: "audioFormat")]
  property audio_format : String?
  @[JSON::Field(key: "audioSamplesPerSecond")]
  property audio_samples_per_second : Int32?
  property bitrate : Int32?
  property duration : Int32?
  @[JSON::Field(key: "fourCC")]
  property four_cc : String?
  @[JSON::Field(key: "frameRate")]
  property frame_rate : ReferenceNumeric?
  property height : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property width : Int32?
end
