require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphLocation
  include Serde::Auto
  use_discriminator "@odata.type", {#microsoft.graph.locationConstraintItem: microsoft.graph.locationConstraintItem}

  property address : PhysicalAddress?
  property coordinates : OutlookGeoCoordinates?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "locationEmailAddress")]
  property location_email_address : String?
  @[JSON::Field(key: "locationType")]
  property location_type : LocationType?
  @[JSON::Field(key: "locationUri")]
  property location_uri : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "uniqueId")]
  property unique_id : String?
  @[JSON::Field(key: "uniqueIdType")]
  property unique_id_type : LocationUniqueIdType?
end
