module OpenApi
  module Http
    class AllowedHostsValidator
      @valid_hosts : Set(String)

      def initialize(valid_hosts : Array(String) = [] of String)
        @valid_hosts = Set(String).new
        set_allowed_hosts(valid_hosts)
      end

      def allowed_hosts : Array(String)
        @valid_hosts.to_a
      end

      def set_allowed_hosts(hosts : Array(String))
        @valid_hosts = Set(String).new
        hosts.each do |host|
          @valid_hosts.add(host.downcase)
        end
      end

      def set_allowed_hosts_error_check(hosts : Array(String))
        @valid_hosts = Set(String).new
        hosts.each do |host|
          lower_host = host.downcase
          if lower_host.starts_with?("http://") || lower_host.starts_with?("https://")
            raise ArgumentError.new("host should not contain http or https prefix")
          end
          @valid_hosts.add(lower_host)
        end
      end

      def url_host_allowed?(uri : URI?) : Bool
        return false if uri.nil?

        host = uri.hostname
        return false if host.nil? || host.empty?

        return true if @valid_hosts.empty?
        @valid_hosts.includes?(host.downcase)
      end
    end
  end
end
