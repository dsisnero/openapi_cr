require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class MicrosoftGraphPrinterDefaults
  include Serde::Auto

  @[JSON::Field(key: "colorMode")]
  property color_mode : PrintColorMode?
  @[JSON::Field(key: "contentType")]
  property content_type : String?
  @[JSON::Field(key: "copiesPerJob")]
  property copies_per_job : Int32?
  property dpi : Int32?
  @[JSON::Field(key: "duplexMode")]
  property duplex_mode : PrintDuplexMode?
  property finishings : PrintFinishing?
  @[JSON::Field(key: "fitPdfToPage")]
  property fit_pdf_to_page : Bool?
  @[JSON::Field(key: "inputBin")]
  property input_bin : String?
  @[JSON::Field(key: "mediaColor")]
  property media_color : String?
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
  @[JSON::Field(key: "pagesPerSheet")]
  property pages_per_sheet : Int32?
  property quality : PrintQuality?
  property scaling : PrintScaling?
end
