require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

module Models
  class FileObject
    include Serde::Auto

    @[Serde::Field(key: "mimeType")]
    property mime_type : String?

    def initialize(
      *,
      @mime_type : String | Nil = nil,
      )
    end
  end # class FileObject
end # module Models
