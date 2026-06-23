require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBroadcastMeetingCaptionSettings
  include Serde::Auto

  @[JSON::Field(key: "isCaptionEnabled")]
  property is_caption_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "spokenLanguage")]
  property spoken_language : String?
  @[JSON::Field(key: "translationLanguages")]
  property translation_languages : Array(String)?
end
