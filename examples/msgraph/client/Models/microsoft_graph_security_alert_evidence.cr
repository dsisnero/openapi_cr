require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityAlertEvidence
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.security.analyzedMessageEvidence: microsoft.graph.security.analyzedMessageEvidence, #microsoft.graph.security.cloudApplicationEvidence: microsoft.graph.security.cloudApplicationEvidence, #microsoft.graph.security.deviceEvidence: microsoft.graph.security.deviceEvidence, #microsoft.graph.security.fileEvidence: microsoft.graph.security.fileEvidence, #microsoft.graph.security.ipEvidence: microsoft.graph.security.ipEvidence, #microsoft.graph.security.mailClusterEvidence: microsoft.graph.security.mailClusterEvidence, #microsoft.graph.security.mailboxEvidence: microsoft.graph.security.mailboxEvidence, #microsoft.graph.security.oauthApplicationEvidence: microsoft.graph.security.oauthApplicationEvidence, #microsoft.graph.security.processEvidence: microsoft.graph.security.processEvidence, #microsoft.graph.security.registryKeyEvidence: microsoft.graph.security.registryKeyEvidence, #microsoft.graph.security.registryValueEvidence: microsoft.graph.security.registryValueEvidence, #microsoft.graph.security.securityGroupEvidence: microsoft.graph.security.securityGroupEvidence, #microsoft.graph.security.urlEvidence: microsoft.graph.security.urlEvidence, #microsoft.graph.security.userEvidence: microsoft.graph.security.userEvidence}

  @[JSON::Field(key: "createdDateTime")]
  property created_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "remediationStatus")]
  property remediation_status : EvidenceRemediationStatus?
  @[JSON::Field(key: "remediationStatusDetails")]
  property remediation_status_details : String?
  property roles : Array(JSON::Any)?
  property tags : Array(String)?
  property verdict : EvidenceVerdict?
end
