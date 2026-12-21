require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

module Models
  class DriveItem
    include Serde::Auto

    property file : FileObject?
    property folder : Folder?
    property id : String?
    property name : String?
    property size : Int64?

    def initialize(
      *,
      @file : FileObject | Nil = nil,
      @folder : Folder | Nil = nil,
      @id : String | Nil = nil,
      @name : String | Nil = nil,
      @size : Int64 | Nil = nil,
      )
    end
  end # class DriveItem
end # module Models
