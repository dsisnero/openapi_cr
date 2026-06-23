module OpenApiGenerator
  module Codegen
    class ConstructorWriter
      def write(writer : LanguageWriter, klass : CodeDOM::CodeClass, is_root_client : Bool = false) : Nil
        if is_root_client
          write_root_client(writer, klass)
        elsif klass.name == "BaseRequestBuilder"
          signature = "def initialize(@path_parameters : Hash(String, String), @request_adapter : RequestAdapter)"
          writer.start_block(signature)
          writer.close_block
        elsif !klass.parent_class_name.empty?
          signature = "def initialize(path_parameters : Hash(String, String), request_adapter : RequestAdapter)"
          writer.start_block(signature)
          writer.line("super(path_parameters, request_adapter)")
          writer.close_block
        else
          signature = "def initialize(@request_adapter : RequestAdapter)"
          writer.start_block(signature)
          writer.line("@path_parameters = {\"baseurl\" => @request_adapter.base_url}")
          writer.close_block
        end
      end

      private def write_root_client(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        root_url = klass.api_root_url
        host = extract_host(root_url)

        # Constants
        writer.line("API_ROOT = \"#{root_url}\"")
        writer.line("HOST    = \"#{host}\"")
        writer.blank_line

        # No-arg constructor: auto-creates StdlibRequestAdapter
        writer.start_block("def initialize")
        writer.line("initialize(StdlibRequestAdapter.new(API_ROOT))")
        writer.close_block
        writer.blank_line

        # Explicit adapter constructor (DI — swap StdlibRequestAdapter for any RequestAdapter)
        writer.start_block("def initialize(@request_adapter : RequestAdapter)")
        writer.line("if @request_adapter.base_url.empty?")
        writer.line("  @request_adapter.base_url = API_ROOT")
        writer.line("end")
        writer.line("@path_parameters = {\"baseurl\" => @request_adapter.base_url}")
        writer.close_block
        writer.blank_line

        # Factory: static PAT/bearer token
        writer.start_block("def self.with_pat(token : String) : self")
        writer.line("auth = BearerTokenAccessTokenProvider.new(token)")
        writer.line("provider = BaseBearerTokenAuthenticationProvider.new(auth)")
        writer.line("adapter = StdlibRequestAdapter.new(API_ROOT, auth_provider: provider)")
        writer.line("new(adapter)")
        writer.close_block
        writer.blank_line

        # Factory: anonymous/unauthenticated
        writer.start_block("def self.anonymous : self")
        writer.line("new(StdlibRequestAdapter.new(API_ROOT))")
        writer.close_block
        writer.blank_line

        # Factory: create a token store for this API
        writer.start_block("def self.create_token_store(app_id : String) : TokenStore")
        writer.line("TokenStore.new(XdgTokenStore.default_path_for(app_id: app_id, host: HOST))")
        writer.close_block
        writer.blank_line

        # Factory: read token from environment variable
        writer.start_block("def self.from_env(env_var : String = \"MS_GRAPH_TOKEN\") : self")
        writer.line("auth = EnvAccessTokenProvider.new(env_var)")
        writer.line("provider = BaseBearerTokenAuthenticationProvider.new(auth)")
        writer.line("adapter = StdlibRequestAdapter.new(API_ROOT, auth_provider: provider)")
        writer.line("new(adapter)")
        writer.close_block
        writer.blank_line

        # Factory: OAuth2 client credentials (server-to-server)
        writer.start_block("def self.with_client_credentials(token_url : String, client_id : String, client_secret : String, scope : String? = nil) : self")
        writer.line("oauth2 = OAuth2AccessTokenProvider.new(")
        writer.line("  token_url: token_url, client_id: client_id, client_secret: client_secret, scope: scope,")
        writer.line("  token_store: create_token_store(\"#{klass.name.downcase}\")")
        writer.line(")")
        writer.line("provider = BaseBearerTokenAuthenticationProvider.new(oauth2)")
        writer.line("adapter = StdlibRequestAdapter.new(API_ROOT, auth_provider: provider)")
        writer.line("new(adapter)")
        writer.close_block
      end

      private def extract_host(url : String) : String
        uri = URI.parse(url)
        uri.host || "localhost"
      rescue
        "localhost"
      end
    end
  end
end
