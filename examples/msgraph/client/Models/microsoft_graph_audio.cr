require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphAudio
  include Serde::Auto

  property album : String?
  @[JSON::Field(key: "albumArtist")]
  property album_artist : String?
  property artist : String?
  property bitrate : Int32?
  property composers : String?
  property copyright : String?
  property disc : Int32?
  @[JSON::Field(key: "discCount")]
  property disc_count : Int32?
  property duration : Int32?
  property genre : String?
  @[JSON::Field(key: "hasDrm")]
  property has_drm : Bool?
  @[JSON::Field(key: "isVariableBitrate")]
  property is_variable_bitrate : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property title : String?
  property track : Int32?
  @[JSON::Field(key: "trackCount")]
  property track_count : Int32?
  property year : Int32?
end
