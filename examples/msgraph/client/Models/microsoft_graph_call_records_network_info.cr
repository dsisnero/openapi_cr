require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./reference_numeric"


class MicrosoftGraphCallRecordsNetworkInfo
  include Serde::Auto

  @[JSON::Field(key: "bandwidthLowEventRatio")]
  property bandwidth_low_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "basicServiceSetIdentifier")]
  property basic_service_set_identifier : String?
  @[JSON::Field(key: "connectionType")]
  property connection_type : NetworkConnectionType?
  @[JSON::Field(key: "delayEventRatio")]
  property delay_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "dnsSuffix")]
  property dns_suffix : String?
  @[JSON::Field(key: "ipAddress")]
  property ip_address : String?
  @[JSON::Field(key: "linkSpeed")]
  property link_speed : Int32?
  @[JSON::Field(key: "macAddress")]
  property mac_address : String?
  @[JSON::Field(key: "networkTransportProtocol")]
  property network_transport_protocol : NetworkTransportProtocol?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property port : Int32?
  @[JSON::Field(key: "receivedQualityEventRatio")]
  property received_quality_event_ratio : ReferenceNumeric?
  @[JSON::Field(key: "reflexiveIPAddress")]
  property reflexiveip_address : String?
  @[JSON::Field(key: "relayPort")]
  property relay_port : Int32?
  @[JSON::Field(key: "relayIPAddress")]
  property relayip_address : String?
  @[JSON::Field(key: "sentQualityEventRatio")]
  property sent_quality_event_ratio : ReferenceNumeric?
  property subnet : String?
  @[JSON::Field(key: "traceRouteHops")]
  property trace_route_hops : Array(JSON::Any)?
  @[JSON::Field(key: "wifiBand")]
  property wifi_band : WifiBand?
  @[JSON::Field(key: "wifiBatteryCharge")]
  property wifi_battery_charge : Int32?
  @[JSON::Field(key: "wifiChannel")]
  property wifi_channel : Int32?
  @[JSON::Field(key: "wifiMicrosoftDriver")]
  property wifi_microsoft_driver : String?
  @[JSON::Field(key: "wifiMicrosoftDriverVersion")]
  property wifi_microsoft_driver_version : String?
  @[JSON::Field(key: "wifiRadioType")]
  property wifi_radio_type : WifiRadioType?
  @[JSON::Field(key: "wifiSignalStrength")]
  property wifi_signal_strength : Int32?
  @[JSON::Field(key: "wifiVendorDriver")]
  property wifi_vendor_driver : String?
  @[JSON::Field(key: "wifiVendorDriverVersion")]
  property wifi_vendor_driver_version : String?
end
