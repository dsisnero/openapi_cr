require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSigningCertificateUpdateStatus
  include Serde::Auto

  @[JSON::Field(key: "certificateUpdateResult")]
  property certificate_update_result : String?
  @[JSON::Field(key: "lastRunDateTime")]
  property last_run_date_time : String?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
