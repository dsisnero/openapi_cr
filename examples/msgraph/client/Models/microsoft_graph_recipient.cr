require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphRecipient
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.attendee: microsoft.graph.attendee, #microsoft.graph.attendeeBase: microsoft.graph.attendeeBase}

  @[JSON::Field(key: "emailAddress")]
  property email_address : EmailAddress?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
