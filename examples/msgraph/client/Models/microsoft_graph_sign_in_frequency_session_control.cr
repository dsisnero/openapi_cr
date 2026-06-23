require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphSignInFrequencySessionControl < ConditionalAccessSessionControl
  include Serde::Auto

  @[JSON::Field(key: "authenticationType")]
  property authentication_type : SignInFrequencyAuthenticationType?
  @[JSON::Field(key: "frequencyInterval")]
  property frequency_interval : SignInFrequencyInterval?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property type : SigninFrequencyType?
  property value : Int32?
end
