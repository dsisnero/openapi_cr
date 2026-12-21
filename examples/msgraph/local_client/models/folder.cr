require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

module Models
  class Folder
    include Serde::Auto

    @[Serde::Field(key: "childCount")]
    property child_count : Int32?

    def initialize(
      *,
      @child_count : Int32 | Nil = nil,
      )
    end
  end # class Folder
end # module Models
