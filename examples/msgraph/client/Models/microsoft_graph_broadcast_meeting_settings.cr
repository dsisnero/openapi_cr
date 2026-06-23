require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphBroadcastMeetingSettings
  include Serde::Auto

  @[JSON::Field(key: "allowedAudience")]
  property allowed_audience : BroadcastMeetingAudience?
  property captions : BroadcastMeetingCaptionSettings?
  @[JSON::Field(key: "isAttendeeReportEnabled")]
  property is_attendee_report_enabled : Bool?
  @[JSON::Field(key: "isQuestionAndAnswerEnabled")]
  property is_question_and_answer_enabled : Bool?
  @[JSON::Field(key: "isRecordingEnabled")]
  property is_recording_enabled : Bool?
  @[JSON::Field(key: "isVideoOnDemandEnabled")]
  property is_video_on_demand_enabled : Bool?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
end
