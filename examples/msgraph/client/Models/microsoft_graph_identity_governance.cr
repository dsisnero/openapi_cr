require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphIdentityGovernance
  include Serde::Auto

  @[JSON::Field(key: "accessReviews")]
  property access_reviews : AccessReviewSet?
  @[JSON::Field(key: "appConsent")]
  property app_consent : AppConsentApprovalRoute?
  @[JSON::Field(key: "entitlementManagement")]
  property entitlement_management : EntitlementManagement?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "termsOfUse")]
  property terms_of_use : TermsOfUseContainer?
end
