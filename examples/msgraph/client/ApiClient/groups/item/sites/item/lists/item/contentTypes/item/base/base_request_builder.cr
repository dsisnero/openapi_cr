require "openapi"
require "openapi/request_aliases"
require "serde"

include OpenApi::RequestAliases

class BaseRequestBuilder
  getter path_parameters : Hash(String, String) = {} of String => String
  getter request_adapter : RequestAdapter
  getter url_template : String = "{+baseurl}/groups/{group%2Did}/sites/{site%2Did}/lists/{list%2Did}/contentTypes/{contentType%2Did}/base{?%24expand,%24select}"
  API_ROOT = ""
  HOST    = "localhost"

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
  def get(request_configuration : RequestConfiguration? = nil) : Channel(ContentType)
    request_info = to_get_request_information(request_configuration)
    @request_adapter.send(request_info, ContentType)
  end

  private def to_get_request_information(request_configuration : RequestConfiguration?) : RequestInfo
    request_info = RequestInfo.new(
      http_method: "GET",
      url_template: @url_template,
      path_parameters: @path_parameters
    )
    request_info.add_header("Accept", "application/json")
    request_info.query_parameters = request_configuration.try(&.query_parameters)
    request_info
  end
  def with_url(raw_url : String)
    raise ArgumentError.new("raw_url cannot be nil") if raw_url.nil?
    BaseRequestBuilder.new(raw_url, @request_adapter)
  end
end
