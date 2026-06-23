require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphStandardTimeZoneOffset
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.daylightTimeZoneOffset: microsoft.graph.daylightTimeZoneOffset}

  @[JSON::Field(key: "dayOccurrence")]
  property day_occurrence : Int32?
  @[JSON::Field(key: "dayOfWeek")]
  property day_of_week : DayOfWeek?
  property month : Int32?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property time : String?
  property year : Int32?
end
