require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrintJobConfiguration
  include Serde::Auto

  property collate : Bool?
  @[JSON::Field(key: "colorMode")]
  property color_mode : PrintColorMode?
  property copies : Int32?
  property dpi : Int32?
  @[JSON::Field(key: "duplexMode")]
  property duplex_mode : PrintDuplexMode?
  @[JSON::Field(key: "feedOrientation")]
  property feed_orientation : PrinterFeedOrientation?
  property finishings : PrintFinishing?
  @[JSON::Field(key: "fitPdfToPage")]
  property fit_pdf_to_page : Bool?
  @[JSON::Field(key: "inputBin")]
  property input_bin : String?
  property margin : PrintMargin?
  @[JSON::Field(key: "mediaSize")]
  property media_size : String?
  @[JSON::Field(key: "mediaType")]
  property media_type : String?
  @[JSON::Field(key: "multipageLayout")]
  property multipage_layout : PrintMultipageLayout?
  @[JSON::Field(key: "@odata.type")]
  property odata_type : String?
  property orientation : PrintOrientation?
  @[JSON::Field(key: "outputBin")]
  property output_bin : String?
  @[JSON::Field(key: "pageRanges")]
  property page_ranges : IntegerRange?
  @[JSON::Field(key: "pagesPerSheet")]
  property pages_per_sheet : Int32?
  property quality : PrintQuality?
  property scaling : PrintScaling?
end
