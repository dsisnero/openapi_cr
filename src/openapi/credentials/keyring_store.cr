require "keyring"

module OpenApi
  module Credentials
    # Provider-neutral secure storage for CLI credentials. The platform keyring
    # selects Keychain, Credential Manager, Secret Service, or its encrypted
    # fallback without changing callers.
    class KeyringStore
      SERVICE_NAME = "openapi-cli"

      def initialize(@keyring : Keyring::Keyring = Keyring::Keyring.new, @service : String = SERVICE_NAME)
      end

      def read(account : String) : String?
        @keyring.get_password(@service, account)
      rescue Keyring::Error
        nil
      end

      def write(account : String, secret : String) : Nil
        raise ArgumentError.new("credential cannot be empty") if secret.empty?
        @keyring.set_password(@service, account, secret)
      end

      def delete(account : String) : Bool
        @keyring.delete_password(@service, account)
        true
      rescue Keyring::PasswordDeleteError
        false
      end

      def self.account_for(provider : String, subject : String = "default") : String
        "#{provider}:#{subject}"
      end

      def account_for(provider : String, subject : String = "default") : String
        self.class.account_for(provider, subject)
      end
    end
  end
end
