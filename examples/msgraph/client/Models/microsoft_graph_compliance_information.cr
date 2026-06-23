require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphComplianceInformation
  include Serde::Auto

  @[JSON::Field(key: "certificationControls")]
  property certification_controls : CertificationControl?
  @[JSON::Field(key: "certificationName")]
  property certification_name : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
