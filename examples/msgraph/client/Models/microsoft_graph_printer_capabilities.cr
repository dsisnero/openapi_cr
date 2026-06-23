require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrinterCapabilities
  include Serde::Auto

  @[JSON::Field(key: "bottomMargins")]
  property bottom_margins : Array(Int32)?
  property collation : Bool?
  @[JSON::Field(key: "colorModes")]
  property color_modes : PrintColorMode?
  @[JSON::Field(key: "contentTypes")]
  property content_types : Array(String)?
  @[JSON::Field(key: "copiesPerJob")]
  property copies_per_job : IntegerRange?
  property dpis : Array(Int32)?
  @[JSON::Field(key: "duplexModes")]
  property duplex_modes : PrintDuplexMode?
  @[JSON::Field(key: "feedOrientations")]
  property feed_orientations : PrinterFeedOrientation?
  property finishings : PrintFinishing?
  @[JSON::Field(key: "inputBins")]
  property input_bins : Array(String)?
  @[JSON::Field(key: "isColorPrintingSupported")]
  property is_color_printing_supported : Bool?
  @[JSON::Field(key: "isPageRangeSupported")]
  property is_page_range_supported : Bool?
  @[JSON::Field(key: "leftMargins")]
  property left_margins : Array(Int32)?
  @[JSON::Field(key: "mediaColors")]
  property media_colors : Array(String)?
  @[JSON::Field(key: "mediaSizes")]
  property media_sizes : Array(String)?
  @[JSON::Field(key: "mediaTypes")]
  property media_types : Array(String)?
  @[JSON::Field(key: "multipageLayouts")]
  property multipage_layouts : PrintMultipageLayout?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property orientations : PrintOrientation?
  @[JSON::Field(key: "outputBins")]
  property output_bins : Array(String)?
  @[JSON::Field(key: "pagesPerSheet")]
  property pages_per_sheet : Array(Int32)?
  property qualities : PrintQuality?
  @[JSON::Field(key: "rightMargins")]
  property right_margins : Array(Int32)?
  property scalings : PrintScaling?
  @[JSON::Field(key: "supportsFitPdfToPage")]
  property supports_fit_pdf_to_page : Bool?
  @[JSON::Field(key: "topMargins")]
  property top_margins : Array(Int32)?
end
