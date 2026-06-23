require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphWorkbookChartDataLabels < Entity
  include Serde::Auto

  property format : WorkbookChartDataLabelFormat?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property position : String?
  property separator : String?
  @[JSON::Field(key: "showBubbleSize")]
  property show_bubble_size : Bool?
  @[JSON::Field(key: "showCategoryName")]
  property show_category_name : Bool?
  @[JSON::Field(key: "showLegendKey")]
  property show_legend_key : Bool?
  @[JSON::Field(key: "showPercentage")]
  property show_percentage : Bool?
  @[JSON::Field(key: "showSeriesName")]
  property show_series_name : Bool?
  @[JSON::Field(key: "showValue")]
  property show_value : Bool?
end
