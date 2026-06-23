require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDomain < Entity
  include Serde::Auto

  @[JSON::Field(key: "authenticationType")]
  property authentication_type : String?
  @[JSON::Field(key: "availabilityStatus")]
  property availability_status : String?
  @[JSON::Field(key: "domainNameReferences")]
  property domain_name_references : Array(JSON::Any)?
  @[JSON::Field(key: "federationConfiguration")]
  property federation_configuration : Array(JSON::Any)?
  @[JSON::Field(key: "isAdminManaged")]
  property is_admin_managed : Bool?
  @[JSON::Field(key: "isDefault")]
  property is_default : Bool?
  @[JSON::Field(key: "isInitial")]
  property is_initial : Bool?
  @[JSON::Field(key: "isRoot")]
  property is_root : Bool?
  @[JSON::Field(key: "isVerified")]
  property is_verified : Bool?
  property manufacturer : String?
  property model : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "passwordNotificationWindowInDays")]
  property password_notification_window_in_days : Int32?
  @[JSON::Field(key: "passwordValidityPeriodInDays")]
  property password_validity_period_in_days : Int32?
  @[JSON::Field(key: "serviceConfigurationRecords")]
  property service_configuration_records : Array(JSON::Any)?
  property state : DomainState?
  @[JSON::Field(key: "supportedServices")]
  property supported_services : Array(String)?
  @[JSON::Field(key: "verificationDnsRecords")]
  property verification_dns_records : Array(JSON::Any)?
end
