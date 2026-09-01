require "../spec_helper"
require "file_utils"

include OpenApi::Http

describe KeyringTokenStore do
  it "persists OAuth tokens in the credential store instead of a token file" do
    directory = File.join(Dir.tempdir, "openapi-token-keyring-#{Random.rand(1_000_000)}")
    backend = Keyring::FileBackend.new(File.join(directory, "credentials.enc.json"), Keyring::Encryption.generate_key)
    credentials = OpenApi::Credentials::KeyringStore.new(Keyring::Keyring.new(backend: backend))
    store = KeyringTokenStore.new("graph", "tenant:client", credentials)
    token = OAuth2Token.new(access_token: "access", refresh_token: "refresh", expires_in: 3600, scope: "User.Read")

    begin
      store.load.should be_nil
      store.save(token)

      loaded = store.load.not_nil!
      loaded.access_token.should eq("access")
      loaded.refresh_token.should eq("refresh")
      loaded.scope.should eq("User.Read")
      store.delete.should be_true
      store.load.should be_nil
    ensure
      FileUtils.rm_rf(directory)
    end
  end
end
