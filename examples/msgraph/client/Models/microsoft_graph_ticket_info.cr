require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTicketInfo
  include Serde::Auto

  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "ticketNumber")]
  property ticket_number : String?
  @[JSON::Field(key: "ticketSystem")]
  property ticket_system : String?
end
