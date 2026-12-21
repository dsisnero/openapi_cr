require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

module Drives
  module Item
    module Items
      module Item
        module Children
          # List children of a driveItem
          class ChildrenRequestBuilderGetQueryParameters
            include Serde::Auto
            include OpenApi::Http::RequestQueryParameters

            # Order items by property values.
            @[Serde::Field(key: "$orderby")]
            # query: $orderby
            property orderby : String?
            # Show only the first n items.
            @[Serde::Field(key: "$top")]
            # query: $top
            property top : Int32?

            def initialize
            end

            def to_query_parameters : Hash(String, String)
              h = {} of String => String
              if v = @orderby
                h["$orderby"] = v.to_s
              end
              if v = @top
                h["$top"] = v.to_s
              end
              h
            end
          end # class ChildrenRequestBuilderGetQueryParameters
        end # module Children
      end # module Item
    end # module Items
  end # module Item
end # module Drives
