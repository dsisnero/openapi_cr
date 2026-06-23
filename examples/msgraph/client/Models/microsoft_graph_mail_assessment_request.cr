require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphMailAssessmentRequest < ThreatAssessmentRequest
  include Serde::Auto

  @[JSON::Field(key: "destinationRoutingReason")]
  property destination_routing_reason : MailDestinationRoutingReason?
  @[JSON::Field(key: "messageUri")]
  property message_uri : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "recipientEmail")]
  property recipient_email : String?
end
