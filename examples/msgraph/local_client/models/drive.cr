require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

module Models
  class Drive
    include Serde::Auto

    @[Serde::Field(key: "driveType")]
    property drive_type : String?
    property id : String?
    property name : String?

    def initialize(
      *,
      @drive_type : String | Nil = nil,
      @id : String | Nil = nil,
      @name : String | Nil = nil,
      )
    end
  end # class Drive
end # module Models
