require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphCertification
  include Serde::Auto

  @[JSON::Field(key: "certificationDetailsUrl")]
  property certification_details_url : String?
  @[JSON::Field(key: "certificationExpirationDateTime")]
  property certification_expiration_date_time : String?
  @[JSON::Field(key: "isCertifiedByMicrosoft")]
  property is_certified_by_microsoft : Bool?
  @[JSON::Field(key: "isPublisherAttested")]
  property is_publisher_attested : Bool?
  @[JSON::Field(key: "lastCertificationDateTime")]
  property last_certification_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
