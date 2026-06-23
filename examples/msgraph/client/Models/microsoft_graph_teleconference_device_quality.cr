require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphTeleconferenceDeviceQuality
  include Serde::Auto

  @[JSON::Field(key: "callChainId")]
  property call_chain_id : String?
  @[JSON::Field(key: "cloudServiceDeploymentEnvironment")]
  property cloud_service_deployment_environment : String?
  @[JSON::Field(key: "cloudServiceDeploymentId")]
  property cloud_service_deployment_id : String?
  @[JSON::Field(key: "cloudServiceInstanceName")]
  property cloud_service_instance_name : String?
  @[JSON::Field(key: "cloudServiceName")]
  property cloud_service_name : String?
  @[JSON::Field(key: "deviceDescription")]
  property device_description : String?
  @[JSON::Field(key: "deviceName")]
  property device_name : String?
  @[JSON::Field(key: "mediaLegId")]
  property media_leg_id : String?
  @[JSON::Field(key: "mediaQualityList")]
  property media_quality_list : Array(JSON::Any)?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "participantId")]
  property participant_id : String?
end
