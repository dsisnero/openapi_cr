require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

module Models
  class DriveItemCollectionResponse
    include Serde::Auto

    property value : Array(DriveItem)?

    def initialize(
      *,
      @value : Array(DriveItem) | Nil = [] of DriveItem,
      )
    end
  end # class DriveItemCollectionResponse
end # module Models
