require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDeviceManagementExchangeConnector < Entity
  include Serde::Auto

  @[JSON::Field(key: "connectorServerName")]
  property connector_server_name : String?
  @[JSON::Field(key: "exchangeAlias")]
  property exchange_alias : String?
  @[JSON::Field(key: "exchangeConnectorType")]
  property exchange_connector_type : DeviceManagementExchangeConnectorType?
  @[JSON::Field(key: "exchangeOrganization")]
  property exchange_organization : String?
  @[JSON::Field(key: "lastSyncDateTime")]
  property last_sync_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "primarySmtpAddress")]
  property primary_smtp_address : String?
  @[JSON::Field(key: "serverName")]
  property server_name : String?
  property status : DeviceManagementExchangeConnectorStatus?
  property version : String?
end
