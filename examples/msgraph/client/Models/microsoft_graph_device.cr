require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphDevice < DirectoryObject
  include Serde::Auto

  @[JSON::Field(key: "accountEnabled")]
  property account_enabled : Bool?
  @[JSON::Field(key: "alternativeSecurityIds")]
  property alternative_security_ids : Array(JSON::Any)?
  @[JSON::Field(key: "approximateLastSignInDateTime")]
  property approximate_last_sign_in_date_time : String?
  @[JSON::Field(key: "complianceExpirationDateTime")]
  property compliance_expiration_date_time : String?
  @[JSON::Field(key: "deviceId")]
  property device_id : String?
  @[JSON::Field(key: "deviceMetadata")]
  property device_metadata : String?
  @[JSON::Field(key: "deviceVersion")]
  property device_version : Int32?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  property extensions : Array(JSON::Any)?
  @[JSON::Field(key: "isCompliant")]
  property is_compliant : Bool?
  @[JSON::Field(key: "isManaged")]
  property is_managed : Bool?
  @[JSON::Field(key: "mdmAppId")]
  property mdm_app_id : String?
  @[JSON::Field(key: "memberOf")]
  property member_of : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "onPremisesLastSyncDateTime")]
  property on_premises_last_sync_date_time : String?
  @[JSON::Field(key: "onPremisesSyncEnabled")]
  property on_premises_sync_enabled : Bool?
  @[JSON::Field(key: "operatingSystem")]
  property operating_system : String?
  @[JSON::Field(key: "operatingSystemVersion")]
  property operating_system_version : String?
  @[JSON::Field(key: "physicalIds")]
  property physical_ids : Array(String)?
  @[JSON::Field(key: "profileType")]
  property profile_type : String?
  @[JSON::Field(key: "registeredOwners")]
  property registered_owners : Array(JSON::Any)?
  @[JSON::Field(key: "registeredUsers")]
  property registered_users : Array(JSON::Any)?
  @[JSON::Field(key: "systemLabels")]
  property system_labels : Array(String)?
  @[JSON::Field(key: "transitiveMemberOf")]
  property transitive_member_of : Array(JSON::Any)?
  @[JSON::Field(key: "trustType")]
  property trust_type : String?
end
