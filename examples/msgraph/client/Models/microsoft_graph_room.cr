require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRoom < Place
  include Serde::Auto

  @[JSON::Field(key: "audioDeviceName")]
  property audio_device_name : String?
  @[JSON::Field(key: "bookingType")]
  property booking_type : BookingType?
  property building : String?
  property capacity : Int32?
  @[JSON::Field(key: "displayDeviceName")]
  property display_device_name : String?
  @[JSON::Field(key: "emailAddress")]
  property email_address : String?
  @[JSON::Field(key: "floorLabel")]
  property floor_label : String?
  @[JSON::Field(key: "floorNumber")]
  property floor_number : Int32?
  @[JSON::Field(key: "isWheelChairAccessible")]
  property is_wheel_chair_accessible : Bool?
  property label : String?
  property nickname : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property tags : Array(String)?
  @[JSON::Field(key: "videoDeviceName")]
  property video_device_name : String?
end
