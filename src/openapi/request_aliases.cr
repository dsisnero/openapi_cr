require "./http/request_adapter"
require "./http/request_info"
require "./http/stdlib_adapter"

module OpenApi
  module RequestAliases
    alias RequestAdapter = Http::RequestAdapter
    alias RequestInfo = Http::RequestInfo
    alias RequestOption = Http::RequestOption
    alias RequestConfiguration = Http::RequestConfiguration
    alias ErrorMappings = Http::ErrorMappings
    alias Parsable = Http::Parsable
    alias ParsableFactory = Http::ParsableFactory
    alias ParseNode = Http::ParseNode
    alias ParseNodeFactory = Http::ParseNodeFactory
    alias SerializationWriter = Http::SerializationWriter
    alias SerializationWriterFactory = Http::SerializationWriterFactory
    alias AuthenticationProvider = Http::AuthenticationProvider
    alias BackingStore = Http::BackingStore
    alias ApiError = Http::ApiError
    alias ApiErrorable = Http::ApiErrorable
    alias StdlibRequestAdapter = Http::StdlibRequestAdapter
    alias BearerTokenAccessTokenProvider = Http::BearerTokenAccessTokenProvider
    alias BaseBearerTokenAuthenticationProvider = Http::BaseBearerTokenAuthenticationProvider
    alias OAuth2AccessTokenProvider = Http::OAuth2AccessTokenProvider
    alias TokenStore = Http::TokenStore
    alias XdgTokenStore = Http::XdgTokenStore
  end
end
