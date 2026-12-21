require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases

require "./children_request_builder_get_query_parameters"

module Drives
  module Item
    module Items
      module Item
        module Children
          def self.get_query_parameters : ChildrenRequestBuilderGetQueryParameters
            ChildrenRequestBuilderGetQueryParameters.new
          end

        end # module Children
      end # module Item
    end # module Items
  end # module Item
end # module Drives
