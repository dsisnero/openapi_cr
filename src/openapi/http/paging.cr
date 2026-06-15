module OpenApi
  module Http
    module PagingService
      abstract def get_paged_data(page_link : PageLinkInfo, all : Bool = false) : Channel(Array(Parsable))
    end

    struct PageLinkInfo
      property request_info : RequestInfo
      property item_name : String
      property next_link_name : String

      def initialize(@request_info : RequestInfo, @item_name : String, @next_link_name : String)
      end
    end
  end
end
