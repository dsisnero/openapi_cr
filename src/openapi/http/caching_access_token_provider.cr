module OpenApi
  module Http
    # Port of TempFolderCachingAccessTokenProvider.cs
    # From vendor/kiota/src/Kiota.Builder/SearchProviders/GitHub/Authentication/
    #
    # Wraps a concrete AccessTokenProvider with file-based caching.
    # On first call, gets token from concrete and saves to disk.
    # On subsequent calls, returns cached token if not expired (6-month file TTL).
    # Cache path: {XDG_CONFIG_HOME}/openapi_cr/{app_id}-{host}.json
    #
    # The cache stores the raw access_token string as JSON:
    #   {"access_token": "...", "saved_at": "2024-01-01T00:00:00Z"}
    class CachingAccessTokenProvider
      include AccessTokenProvider

      @concrete : AccessTokenProvider?
      @api_base_url : String
      @app_id : String

      # 6-month cache TTL (matching kiota upstream)
      CACHE_TTL_MONTHS = 6

      def initialize(
        *,
        @concrete : AccessTokenProvider? = nil,
        @api_base_url : String,
        @app_id : String,
      )
      end

      def get_authorization_token(uri : URI, additional_auth_context : Hash(String, String)?) : String?
        cached = load_cached_token
        if cached && !expired?(cached)
          return cached
        end

        if concrete = @concrete
          token = concrete.get_authorization_token(uri, additional_auth_context)
          save_cached_token(token) if token && !token.empty?
          token
        elsif cached
          cached
        else
          nil
        end
      end

      def allowed_hosts_validator : AllowedHostsValidator?
        @concrete.try(&.allowed_hosts_validator) || AllowedHostsValidator.new
      end

      def cache_file_path : String
        XdgTokenStore.default_path_for(app_id: @app_id, host: host_from_url(@api_base_url))
      end

      def delete_token : Bool
        path = cache_file_path
        if File.exists?(path)
          File.delete(path)
          true
        else
          false
        end
      end

      private def cache_dir : String
        XdgTokenStore.config_dir
      end

      private def host_from_url(url : String) : String
        URI.parse(url).host || "localhost"
      rescue
        "localhost"
      end

      private def load_cached_token : String?
        path = cache_file_path
        return nil unless File.exists?(path)

        begin
          content = File.read(path)
          data = JSON.parse(content)
          data["access_token"]?.try(&.as_s)
        rescue
          nil
        end
      end

      private def save_cached_token(token : String) : Nil
        path = cache_file_path
        dir = File.dirname(path)
        Dir.mkdir_p(dir) unless Dir.exists?(dir)

        io = IO::Memory.new
        json = JSON::Builder.new(io)
        json.start_document
        json.start_object
        json.field("access_token", token)
        json.field("saved_at", Time.utc.to_rfc3339)
        json.end_object
        json.end_document
        File.write(path, io.to_s)
      rescue
        nil
      end

      private def expired?(token : String) : Bool
        path = cache_file_path
        return true unless File.exists?(path)

        begin
          file_time = File.info(path).modification_time
          cutoff = Time.utc - Time::Span.new(days: CACHE_TTL_MONTHS * 30)
          file_time < cutoff
        rescue
          true
        end
      end
    end

    # XDG-compliant path helper for token storage.
    # Resolves to $XDG_CONFIG_HOME/openapi_cr/ or ~/.config/openapi_cr/ by default.
    module XdgTokenStore
      def self.config_dir : String
        xdg = ENV["XDG_CONFIG_HOME"]? || File.join(ENV["HOME"] || "/tmp", ".config")
        File.join(xdg, "openapi_cr")
      end

      def self.default_path_for(*, app_id : String, host : String) : String
        File.join(config_dir, "#{app_id}-#{host}.json")
      end
    end
  end
end
