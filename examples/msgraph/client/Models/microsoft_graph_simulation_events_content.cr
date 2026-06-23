require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphSimulationEventsContent
  include Serde::Auto

  @[JSON::Field(key: "compromisedRate")]
  property compromised_rate : ReferenceNumeric?
  property events : SimulationEvent?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
