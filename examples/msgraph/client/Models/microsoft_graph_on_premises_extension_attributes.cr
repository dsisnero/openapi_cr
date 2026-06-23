require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnPremisesExtensionAttributes
  include Serde::Auto

  @[JSON::Field(key: "extensionAttribute1")]
  property extension_attribute1 : String?
  @[JSON::Field(key: "extensionAttribute10")]
  property extension_attribute10 : String?
  @[JSON::Field(key: "extensionAttribute11")]
  property extension_attribute11 : String?
  @[JSON::Field(key: "extensionAttribute12")]
  property extension_attribute12 : String?
  @[JSON::Field(key: "extensionAttribute13")]
  property extension_attribute13 : String?
  @[JSON::Field(key: "extensionAttribute14")]
  property extension_attribute14 : String?
  @[JSON::Field(key: "extensionAttribute15")]
  property extension_attribute15 : String?
  @[JSON::Field(key: "extensionAttribute2")]
  property extension_attribute2 : String?
  @[JSON::Field(key: "extensionAttribute3")]
  property extension_attribute3 : String?
  @[JSON::Field(key: "extensionAttribute4")]
  property extension_attribute4 : String?
  @[JSON::Field(key: "extensionAttribute5")]
  property extension_attribute5 : String?
  @[JSON::Field(key: "extensionAttribute6")]
  property extension_attribute6 : String?
  @[JSON::Field(key: "extensionAttribute7")]
  property extension_attribute7 : String?
  @[JSON::Field(key: "extensionAttribute8")]
  property extension_attribute8 : String?
  @[JSON::Field(key: "extensionAttribute9")]
  property extension_attribute9 : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
