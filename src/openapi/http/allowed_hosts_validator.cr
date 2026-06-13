module Openapi
  module Http
    class AllowedHostsValidator
      getter allowed_hosts : Array(String)

      def initialize(@allowed_hosts : Array(String) = [] of String)
      end

      def url_host_allowed?(uri : URI) : Bool
        return true if @allowed_hosts.empty?
        @allowed_hosts.any? { |host| uri.host == host }
      end
    end
  end
end
