require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintConnector < Entity
  include Serde::Auto

  @[JSON::Field(key: "appVersion")]
  property app_version : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "fullyQualifiedDomainName")]
  property fully_qualified_domain_name : String?
  property location : PrinterLocation?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "operatingSystem")]
  property operating_system : String?
  @[JSON::Field(key: "registeredDateTime")]
  property registered_date_time : String?
end
