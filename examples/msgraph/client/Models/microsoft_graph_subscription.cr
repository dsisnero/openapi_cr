require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSubscription < Entity
  include Serde::Auto

  @[JSON::Field(key: "applicationId")]
  property application_id : String?
  @[JSON::Field(key: "changeType")]
  property change_type : String?
  @[JSON::Field(key: "clientState")]
  property client_state : String?
  @[JSON::Field(key: "creatorId")]
  property creator_id : String?
  @[JSON::Field(key: "encryptionCertificate")]
  property encryption_certificate : String?
  @[JSON::Field(key: "encryptionCertificateId")]
  property encryption_certificate_id : String?
  @[JSON::Field(key: "expirationDateTime")]
  property expiration_date_time : String?
  @[JSON::Field(key: "includeResourceData")]
  property include_resource_data : Bool?
  @[JSON::Field(key: "latestSupportedTlsVersion")]
  property latest_supported_tls_version : String?
  @[JSON::Field(key: "lifecycleNotificationUrl")]
  property lifecycle_notification_url : String?
  @[JSON::Field(key: "notificationQueryOptions")]
  property notification_query_options : String?
  @[JSON::Field(key: "notificationUrl")]
  property notification_url : String?
  @[JSON::Field(key: "notificationUrlAppId")]
  property notification_url_app_id : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property resource : String?
end
