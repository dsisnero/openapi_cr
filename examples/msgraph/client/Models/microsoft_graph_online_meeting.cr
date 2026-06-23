require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphOnlineMeeting < Entity
  include Serde::Auto

  @[JSON::Field(key: "allowAttendeeToEnableCamera")]
  property allow_attendee_to_enable_camera : Bool?
  @[JSON::Field(key: "allowAttendeeToEnableMic")]
  property allow_attendee_to_enable_mic : Bool?
  @[JSON::Field(key: "allowMeetingChat")]
  property allow_meeting_chat : MeetingChatMode?
  @[JSON::Field(key: "allowTeamworkReactions")]
  property allow_teamwork_reactions : Bool?
  @[JSON::Field(key: "allowedPresenters")]
  property allowed_presenters : OnlineMeetingPresenters?
  @[JSON::Field(key: "attendanceReports")]
  property attendance_reports : Array(JSON::Any)?
  @[JSON::Field(key: "attendeeReport")]
  property attendee_report : Bytes?
  @[JSON::Field(key: "audioConferencing")]
  property audio_conferencing : AudioConferencing?
  @[JSON::Field(key: "broadcastSettings")]
  property broadcast_settings : BroadcastMeetingSettings?
  @[JSON::Field(key: "chatInfo")]
  property chat_info : ChatInfo?
  @[JSON::Field(key: "creationDateTime")]
  property creation_date_time : String?
  @[JSON::Field(key: "endDateTime")]
  property end_date_time : String?
  @[JSON::Field(key: "externalId")]
  property external_id : String?
  @[JSON::Field(key: "isBroadcast")]
  property is_broadcast : Bool?
  @[JSON::Field(key: "isEntryExitAnnounced")]
  property is_entry_exit_announced : Bool?
  @[JSON::Field(key: "joinInformation")]
  property join_information : ItemBody?
  @[JSON::Field(key: "joinMeetingIdSettings")]
  property join_meeting_id_settings : JoinMeetingIdSettings?
  @[JSON::Field(key: "joinWebUrl")]
  property join_web_url : String?
  @[JSON::Field(key: "lobbyBypassSettings")]
  property lobby_bypass_settings : LobbyBypassSettings?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property participants : MeetingParticipants?
  @[JSON::Field(key: "recordAutomatically")]
  property record_automatically : Bool?
  @[JSON::Field(key: "startDateTime")]
  property start_date_time : String?
  property subject : String?
  @[JSON::Field(key: "videoTeleconferenceId")]
  property video_teleconference_id : String?
end
