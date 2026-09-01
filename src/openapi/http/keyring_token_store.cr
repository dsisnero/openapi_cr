module OpenApi
  module Http
    # Adapts the CLI credential store to OAuth's cache contract. Generated
    # clients continue to choose their own authentication provider.
    class KeyringTokenStore
      include OAuth2TokenStore

      def initialize(
        @provider : String,
        @subject : String,
        @credentials : Credentials::KeyringStore = Credentials::KeyringStore.new,
      )
      end

      def save(token : OAuth2Token) : Nil
        io = IO::Memory.new
        token.to_json(JSON::Builder.new(io))
        @credentials.write(account, io.to_s)
      end

      def load : OAuth2Token?
        raw = @credentials.read(account)
        raw ? OAuth2Token.from_json(raw) : nil
      rescue JSON::ParseException
        nil
      end

      def delete : Bool
        @credentials.delete(account)
      end

      private def account : String
        @credentials.account_for(@provider, @subject)
      end
    end
  end
end
