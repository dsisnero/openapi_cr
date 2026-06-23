require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphNetworkConnection
  include Serde::Auto

  @[JSON::Field(key: "applicationName")]
  property application_name : String?
  @[JSON::Field(key: "destinationAddress")]
  property destination_address : String?
  @[JSON::Field(key: "destinationDomain")]
  property destination_domain : String?
  @[JSON::Field(key: "destinationLocation")]
  property destination_location : String?
  @[JSON::Field(key: "destinationPort")]
  property destination_port : String?
  @[JSON::Field(key: "destinationUrl")]
  property destination_url : String?
  property direction : ConnectionDirection?
  @[JSON::Field(key: "domainRegisteredDateTime")]
  property domain_registered_date_time : String?
  @[JSON::Field(key: "localDnsName")]
  property local_dns_name : String?
  @[JSON::Field(key: "natDestinationAddress")]
  property nat_destination_address : String?
  @[JSON::Field(key: "natDestinationPort")]
  property nat_destination_port : String?
  @[JSON::Field(key: "natSourceAddress")]
  property nat_source_address : String?
  @[JSON::Field(key: "natSourcePort")]
  property nat_source_port : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property protocol : SecurityNetworkProtocol?
  @[JSON::Field(key: "riskScore")]
  property risk_score : String?
  @[JSON::Field(key: "sourceAddress")]
  property source_address : String?
  @[JSON::Field(key: "sourceLocation")]
  property source_location : String?
  @[JSON::Field(key: "sourcePort")]
  property source_port : String?
  property status : ConnectionStatus?
  @[JSON::Field(key: "urlParameters")]
  property url_parameters : String?
end
