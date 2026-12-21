require "openapi"
require "openapi/request_aliases"

include OpenApi::RequestAliases
require "./models"
require "./drives/drives_request_builder"
require "./me/me_request_builder"


class LocalGraphClient
  include OpenApi::RequestAliases

  def drives : Drives::DrivesRequestBuilder
    Drives::DrivesRequestBuilder.new(@path_parameters, @request_adapter)
  end
  def me : Me::MeRequestBuilder
    Me::MeRequestBuilder.new(@path_parameters, @request_adapter)
  end
  getter path_parameters : Hash(String, String) = {} of String => String
  getter request_adapter : RequestAdapter
  getter url_template : String = "{+baseurl}/"
  API_ROOT = "https://graph.microsoft.com/v1.0"
  HOST    = "graph.microsoft.com"

  def initialize
    initialize(StdlibRequestAdapter.new(API_ROOT))
  end

  def initialize(@request_adapter : RequestAdapter)
    if @request_adapter.base_url.empty?
      @request_adapter.base_url = API_ROOT
    end
    @path_parameters = {"baseurl" => @request_adapter.base_url}
  end

  def self.with_pat(token : String) : self
    auth = BearerTokenAccessTokenProvider.new(token)
    provider = BaseBearerTokenAuthenticationProvider.new(auth)
    adapter = StdlibRequestAdapter.new(API_ROOT, auth_provider: provider)
    new(adapter)
  end

  def self.anonymous : self
    new(StdlibRequestAdapter.new(API_ROOT))
  end

  def self.create_token_store(app_id : String) : TokenStore
    TokenStore.new(XdgTokenStore.default_path_for(app_id: app_id, host: HOST))
  end

  def self.from_env(env_var : String = "MS_GRAPH_TOKEN") : self
    auth = EnvAccessTokenProvider.new(env_var)
    provider = BaseBearerTokenAuthenticationProvider.new(auth)
    adapter = StdlibRequestAdapter.new(API_ROOT, auth_provider: provider)
    new(adapter)
  end

  def self.with_client_credentials(token_url : String, client_id : String, client_secret : String, scope : String? = nil) : self
    oauth2 = OAuth2AccessTokenProvider.new(
      token_url: token_url, client_id: client_id, client_secret: client_secret, scope: scope,
      token_store: create_token_store("localgraphclient")
    )
    provider = BaseBearerTokenAuthenticationProvider.new(oauth2)
    adapter = StdlibRequestAdapter.new(API_ROOT, auth_provider: provider)
    new(adapter)
  end
end # class LocalGraphClient
