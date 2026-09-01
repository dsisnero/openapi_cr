require "../spec_helper"
require "file_utils"

describe OpenApi::Credentials::KeyringStore do
  it "stores provider credentials behind a stable account name" do
    directory = File.join(Dir.tempdir, "openapi-keyring-#{Random.rand(1_000_000)}")
    path = File.join(directory, "credentials.enc.json")
    backend = Keyring::FileBackend.new(path, Keyring::Encryption.generate_key)
    keyring = Keyring::Keyring.new(backend: backend)
    store = OpenApi::Credentials::KeyringStore.new(keyring)
    account = store.account_for("graph", "tenant:client")

    begin
      store.read(account).should be_nil
      store.write(account, "access-token")
      store.read(account).should eq("access-token")
      store.delete(account).should be_true
      store.read(account).should be_nil
      store.delete(account).should be_false
    ensure
      FileUtils.rm_rf(directory)
    end
  end

  it "rejects empty credentials" do
    directory = File.join(Dir.tempdir, "openapi-keyring-empty-#{Random.rand(1_000_000)}")
    backend = Keyring::FileBackend.new(File.join(directory, "credentials.enc.json"), Keyring::Encryption.generate_key)
    store = OpenApi::Credentials::KeyringStore.new(Keyring::Keyring.new(backend: backend))

    begin
      expect_raises(ArgumentError, "credential cannot be empty") do
        store.write(store.account_for("github"), "")
      end
    ensure
      FileUtils.rm_rf(directory)
    end
  end
end
