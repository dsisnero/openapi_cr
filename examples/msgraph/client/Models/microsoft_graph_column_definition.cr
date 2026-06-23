require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphColumnDefinition < Entity
  include Serde::Auto

  property boolean : BooleanColumn?
  property calculated : CalculatedColumn?
  property choice : ChoiceColumn?
  @[JSON::Field(key: "columnGroup")]
  property column_group : String?
  @[JSON::Field(key: "contentApprovalStatus")]
  property content_approval_status : ContentApprovalStatusColumn?
  property currency : CurrencyColumn?
  @[JSON::Field(key: "dateTime")]
  property date_time : DateTimeColumn?
  @[JSON::Field(key: "defaultValue")]
  property default_value : DefaultColumnValue?
  property description : String?
  @[JSON::Field(key: "displayName")]
  property display_name : String?
  @[JSON::Field(key: "enforceUniqueValues")]
  property enforce_unique_values : Bool?
  property geolocation : GeolocationColumn?
  property hidden : Bool?
  @[JSON::Field(key: "hyperlinkOrPicture")]
  property hyperlink_or_picture : HyperlinkOrPictureColumn?
  property indexed : Bool?
  @[JSON::Field(key: "isDeletable")]
  property is_deletable : Bool?
  @[JSON::Field(key: "isReorderable")]
  property is_reorderable : Bool?
  @[JSON::Field(key: "isSealed")]
  property is_sealed : Bool?
  property lookup : LookupColumn?
  property name : String?
  property number : NumberColumn?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  @[JSON::Field(key: "personOrGroup")]
  property person_or_group : PersonOrGroupColumn?
  @[JSON::Field(key: "propagateChanges")]
  property propagate_changes : Bool?
  @[JSON::Field(key: "readOnly")]
  property read_only : Bool?
  property required : Bool?
  @[JSON::Field(key: "sourceColumn")]
  property source_column : ColumnDefinition?
  @[JSON::Field(key: "sourceContentType")]
  property source_content_type : ContentTypeInfo?
  property term : TermColumn?
  property text : TextColumn?
  property thumbnail : ThumbnailColumn?
  property type : ColumnTypes?
  property validation : ColumnValidation?
end
