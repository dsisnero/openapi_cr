require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases
require "./base_collection_pagination_count_response"


class MicrosoftGraphTeamCollectionResponse < BaseCollectionPaginationCountResponse
  include Serde::Auto

  property value : Array(JSON::Any)?
end
