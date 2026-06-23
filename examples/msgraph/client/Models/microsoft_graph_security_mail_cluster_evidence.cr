require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSecurityMailClusterEvidence < AlertEvidence
  include Serde::Auto

  @[JSON::Field(key: "clusterBy")]
  property cluster_by : String?
  @[JSON::Field(key: "clusterByValue")]
  property cluster_by_value : String?
  @[JSON::Field(key: "emailCount")]
  property email_count : Int32?
  @[JSON::Field(key: "networkMessageIds")]
  property network_message_ids : Array(String)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property query : String?
  property urn : String?
end
