require "clip"
require "file_utils"
require "http/client"
require "digest/sha256"
require "json"
require "tracing"
require "./openapi"
require "./openapi/credentials/keyring_store"
require "./openapi/http/keyring_token_store"
require "./openapi_generator"

module OpenApiGenerator
  @[Clip::Doc("Display the API tree structure from an OpenAPI description.")]
  class ShowCommand
    include Clip::Mapper

    @[Clip::Option("--openapi", "-d")]
    property input : String = ""

    @[Clip::Option("--max-depth")]
    property max_depth : String = "-1"

    def max_depth_i : Int32
      @max_depth.to_i
    end

    @[Clip::Option("--include-path", "-i")]
    property include_paths : Array(String) = [] of String

    @[Clip::Option("--exclude-path", "-e")]
    property exclude_paths : Array(String) = [] of String

    def run
      raise "input file is required (use -d or --openapi)" if @input.empty?

      doc = load_document(@input)
      builder = KiotaBuilder.new("ApiClient", "Models")
      builder.filter_paths(doc, include_patterns: @include_paths, exclude_patterns: @exclude_paths)
      tree = builder.create_uri_space(doc)

      puts tree.to_s(@max_depth.to_i)
    end

    private def load_document(input : String) : OpenAPI::OpenApiDocument
      OpenApiDocumentDownloadService.new.load(input)
    end
  end

  @[Clip::Doc("Generate a Crystal API client from an OpenAPI description.")]
  class GenerateCommand
    include Clip::Mapper

    @[Clip::Option("--openapi", "-d")]
    property input : String = ""

    @[Clip::Option("--output", "-o")]
    property output : String = "./output"

    @[Clip::Option("--client-name", "-c")]
    property client_name : String = "ApiClient"

    @[Clip::Option("--models-name")]
    property models_name : String = "Models"

    @[Clip::Option("--clean-output", "--co")]
    @clean_output : Bool = false

    @[Clip::Option("--include-path", "-i")]
    property include_paths : Array(String) = [] of String

    @[Clip::Option("--exclude-path", "-e")]
    property exclude_paths : Array(String) = [] of String

    @[Clip::Option("--backing-store")]
    property? enable_backing_store : Bool = false

    @[Clip::Option("--structured-mime-types", "-m")]
    property structured_mime_types : Array(String) = ["application/json", "text/plain", "application/x-www-form-urlencoded", "multipart/form-data"] of String

    # The Crystal port has no separate OpenAPI validation-rule pipeline yet.
    # Keep Kiota's option surface so generated invocations remain compatible.
    @[Clip::Option("--disable-validation-rules", "--dvr")]
    property disabled_validation_rules : Array(String) = [] of String

    def clean_output? : Bool
      @clean_output
    end

    def clean_output=(value : Bool)
      @clean_output = value
    end

    def run
      raise "input file is required (use -d or --openapi)" if @input.empty?

      dir_path = File.expand_path(@output)
      Dir.mkdir_p(dir_path)
      if @clean_output && Dir.exists?(dir_path)
        FileUtils.rm_r(dir_path)
        Dir.mkdir(dir_path)
      end

      doc = trace("load document") { load_document(@input) }
      builder = KiotaBuilder.new(@client_name, @models_name, structured_mime_types: @structured_mime_types.flat_map(&.split(/\s+/)))
      trace("filter paths") { builder.filter_paths(doc, include_patterns: @include_paths, exclude_patterns: @exclude_paths) }
      if doc.paths.try(&.empty?)
        raise ArgumentError.new("No paths found in the OpenAPI document.")
      end
      tree = trace("create URI space") { builder.create_uri_space(doc) }
      trace("create source model") { builder.create_source_model(tree) }

      if rn = builder.root_namespace
        Refiners::CrystalRefiner.uses_backing_store = @enable_backing_store
        trace("refine CodeDOM") { Refiners::CrystalRefiner.refine(rn) }
      end

      renderer = Codegen::CodeRenderer.new(dir_path, @client_name)
      if rn = builder.root_namespace
        paths = trace("render namespace") { renderer.render_namespace(rn) }
        puts "Generated #{paths.size} files in #{dir_path}"
        paths.each { |path| puts "  #{path}" }
      end

      write_lock_file(dir_path)
    end

    private def trace(label : String, & : -> T) : T forall T
      return yield unless ENV["OPENAPI_TRACE"]? == "1"
      setup_tracing
      span!(Tracing::Level::INFO, label).in_scope { yield }
    end

    private def setup_tracing : Nil
      return if @@tracing_configured
      Tracing::Subscriber.set_global_default(
        Tracing::Registry.default.with(Tracing::FmtLayer.new(STDERR).compact)
      )
      @@tracing_configured = true
    end

    @@tracing_configured = false

    private def write_lock_file(dir_path : String) : Nil
      hash = Digest::SHA256.hexdigest(OpenApiDocumentDownloadService.new.read(@input))
      lock = {
        "openapi"     => remote_input?(@input) ? @input : File.expand_path(@input),
        "output"      => File.expand_path(@output),
        "client_name" => @client_name,
        "models_name" => @models_name,
        "hash"        => hash,
      }
      File.write(File.join(dir_path, "openapi.lock"), lock.to_pretty_json)
    end

    private def load_document(input : String) : OpenAPI::OpenApiDocument
      result = OpenApiDocumentDownloadService.new.load_with_diagnostics(input, @disabled_validation_rules)
      result.diagnostics.each do |diagnostic|
        next unless diagnostic.severity == OpenApiDiagnosticSeverity::Warning
        STDERR.puts "OpenAPI warning: #{diagnostic.pointer} - #{diagnostic.message}"
      end
      result.document
    end

    private def remote_input?(input : String) : Bool
      uri = URI.parse(input)
      uri.scheme == "http" || uri.scheme == "https"
    rescue URI::Error
      false
    end

    private def clean_directory(dir : String)
      Dir.children(dir).each do |child|
        path = File.join(dir, child)
        if File.directory?(path)
          clean_directory(path)
          Dir.delete(path) rescue nil
        else
          File.delete(path) rescue nil
        end
      end
    end
  end

  @[Clip::Doc("Search for OpenAPI descriptions in registries.")]
  class SearchCommand
    include Clip::Mapper

    @[Clip::Argument]
    property term : String = ""

    def run
      raise "search term is required" if @term.empty?

      apis = fetch_apis
      results = filter_results(apis, @term)

      if results.empty?
        puts "No results found for '#{@term}'"
      else
        puts "Key                                                    Versions"
        puts "---                                                    --------"
        results.first(20).each do |api|
          key = api["key"]?.to_s[0..54].ljust(55)
          versions = case raw_versions = api["versions"]?
                     when JSON::Any
                       if entries = raw_versions.as_a?
                         entries.map(&.to_s).join(", ")
                       elsif entries = raw_versions.as_h?
                         entries.keys.join(", ")
                       else
                         ""
                       end
                     else
                       ""
                     end
          puts "#{key} #{versions}"
        end
        puts "  ... #{results.size} results total" if results.size > 20
      end
    end

    def filter_results(apis : Array(Hash(String, JSON::Any)), term : String) : Array(Hash(String, JSON::Any))
      t = term.downcase
      apis.select do |api|
        key = api["key"]?.to_s.downcase
        key.includes?(t)
      end
    end

    private def fetch_apis : Array(Hash(String, JSON::Any))
      cache_path = File.join(Dir.tempdir, "openapi_apis_guru_cache.json")
      if File.exists?(cache_path) && (Time.utc - File.info(cache_path).modification_time).days < 1
        begin
          return Array(Hash(String, JSON::Any)).from_json(File.read(cache_path))
        rescue
          File.delete(cache_path)
        end
      end

      begin
        client = HTTP::Client.new(URI.parse("https://api.apis.guru"))
        response = client.get("/v2/list.json")
        if response.success?
          raw = JSON.parse(response.body)
          entries = raw.as_h.map do |key, value|
            h = value.as_h
            h["key"] = JSON::Any.new(key) unless h.has_key?("key")
            h
          end
          File.write(cache_path, entries.to_json)
          entries
        else
          [] of Hash(String, JSON::Any)
        end
      rescue
        [] of Hash(String, JSON::Any)
      end
    end
  end

  @[Clip::Doc("Show language support and dependency information.")]
  class InfoCommand
    include Clip::Mapper

    @[Clip::Option("--json")]
    @json_output : Bool = false

    def run
      if @json_output
        puts %({"language":"Crystal","version":"#{OpenApi::VERSION}","dependencies":["serde","http/client","clip"]})
      else
        puts "OpenAPI Crystal Code Generator v#{OpenApi::VERSION}"
        puts
        puts "  Language: Crystal"
        puts "  Dependencies: serde, http/client (stdlib), clip"
        puts
        puts "  Usage: openapi generate -d <openapi.yaml> [-o ./output]"
        puts "         openapi show -d <openapi.yaml>"
        puts "         openapi info"
      end
    end
  end

  @[Clip::Doc("Download an OpenAPI description from a URL.")]
  class DownloadCommand
    include Clip::Mapper

    @[Clip::Argument]
    property key : String = ""

    @[Clip::Option("--output", "-o")]
    property output : String = "openapi.yaml"

    def run
      raise "key is required" if @key.empty?
      url = resolve_download_url(@key)
      raise "URL must start with http:// or https://" unless url.starts_with?("http")

      client = HTTP::Client.new(URI.parse(url))
      response = client.get(url)
      raise "HTTP #{response.status_code} downloading #{url}" unless response.success?

      File.write(@output, response.body)
      puts "Downloaded #{response.body.size} bytes to #{@output}"
    end

    private def resolve_download_url(key : String) : String
      return key if key.starts_with?("http")

      cache_path = File.join(Dir.tempdir, "openapi_apis_guru_cache.json")
      if File.exists?(cache_path)
        begin
          apis = Array(Hash(String, JSON::Any)).from_json(File.read(cache_path))
          apis.each do |api|
            if api["key"]?.to_s == key
              return preferred_download_url(key, api)
            end
          end
        rescue
        end
      end

      client = HTTP::Client.new(URI.parse("https://api.apis.guru"))
      response = client.get("/v2/list.json")
      return key unless response.success?
      raw = JSON.parse(response.body)
      raw.as_h.each do |k, v|
        if k == key
          entry = v.as_h
          entry["key"] = JSON::Any.new(k)
          return preferred_download_url(key, entry)
        end
      end
      key
    end

    private def preferred_download_url(key : String, api : Hash(String, JSON::Any)) : String
      preferred = api["preferred"]?.to_s
      return key if preferred.empty?

      if versions = api["versions"]?.try(&.as_h?)
        if version = versions[preferred]?.try(&.as_h?)
          return version["swaggerUrl"]?.to_s unless version["swaggerUrl"]?.to_s.empty?
          return version["swaggerYamlUrl"]?.to_s unless version["swaggerYamlUrl"]?.to_s.empty?
          return version["openapiUrl"]?.to_s unless version["openapiUrl"]?.to_s.empty?
        end
      end

      "https://api.apis.guru/v2/specs/#{key.gsub(":", "/")}/#{preferred}/swagger.json"
    end
  end

  @[Clip::Doc("Manage provider credentials securely.")]
  class AuthCommand
    include Clip::Mapper

    def self.help_text : String
      <<-TEXT
      Manage credentials in the operating system keyring.

      Usage:
        openapi auth login <provider> [provider options]
        openapi auth status <provider> [--account ACCOUNT]
        openapi auth logout <provider> [--account ACCOUNT]
        openapi auth import <provider> --file TOKEN_FILE [--account ACCOUNT]

      Built-in login providers:
        github  Personal access token. Create one with the minimum required scopes.
        graph   Microsoft Graph device-code login. Requires your Entra app client ID.

      Examples:
        openapi auth login github --pat ghp_...
        openapi auth login graph --client-id CLIENT_ID --tenant common
        openapi auth status graph --account common:CLIENT_ID
        openapi auth import gitlab --file ~/.config/gitlab/token

      Any provider name can be imported, checked, or logged out. Built-in interactive
      login is currently available for github and graph only.
      TEXT
    end

    def self.github_login_help : String
      <<-TEXT
      GitHub authentication uses a personal access token stored in the OS keyring.

      Usage:
        openapi auth login github --pat TOKEN

      Example:
        openapi auth login github --pat ghp_...
      TEXT
    end

    def self.graph_login_help : String
      <<-TEXT
      Microsoft Graph authentication uses OAuth device code flow and stores refresh
      tokens in the OS keyring.

      Usage:
        openapi auth login graph --client-id CLIENT_ID [--tenant common] [--scopes "User.Read Files.Read offline_access"]

      The client ID must belong to an Entra app registration configured for the
      accounts you want to use. Use --account TENANT:CLIENT_ID with status/logout.
      TEXT
    end

    def self.print_help(io : IO = STDOUT) : Nil
      io.puts help_text
    end

    @[Clip::Argument]
    property action : String = ""

    @[Clip::Argument]
    property provider : String = ""

    @[Clip::Option("--account")]
    property account : String = ""

    @[Clip::Option("--pat")]
    property pat : String = ""

    @[Clip::Option("--file")]
    property file : String = ""

    @[Clip::Option("--client-id")]
    property client_id : String = ""

    @[Clip::Option("--tenant")]
    property tenant : String = "common"

    @[Clip::Option("--scopes")]
    property scopes : String = "User.Read Files.Read offline_access"

    def run
      if @action.empty?
        self.class.print_help
        return
      end

      if @provider.empty?
        @action == "login" ? STDOUT.puts("Choose a provider:\n  github\n  graph\n\n#{self.class.help_text}") : self.class.print_help
        return
      end

      case @action
      when "login"
        login
      when "status"
        puts store.read(credential_account) ? "Authenticated: #{@provider}" : "Not authenticated: #{@provider}"
      when "logout"
        puts store.delete(credential_account) ? "Credentials removed for #{@provider}" : "No credentials found for #{@provider}"
      when "import"
        import_legacy_file(store)
        puts "Credentials imported securely for #{@provider}. Remove #{@file} when you no longer need it."
      else
        raise "Unknown auth action: #{@action}. Use login, status, logout, or import."
      end
    end

    def credential_account : String
      subject = @account.empty? ? "default" : @account
      OpenApi::Credentials::KeyringStore.account_for(@provider, subject)
    end

    def import_legacy_file(credentials : OpenApi::Credentials::KeyringStore) : Nil
      raise "--file is required for credential import" if @file.empty?
      token = File.read(@file).strip
      raise "credential file is empty" if token.empty?
      credentials.write(credential_account, token)
    end

    private def login
      case @provider
      when "github"
        raise "--pat is required for GitHub.\n\n#{self.class.github_login_help}" if @pat.empty?
        store.write(credential_account, @pat)
        puts "Credentials stored securely for github"
      when "graph"
        login_graph
      else
        raise "Unsupported login provider: #{@provider}"
      end
    end

    private def login_graph
      raise "--client-id is required for Graph device login.\n\n#{self.class.graph_login_help}" if @client_id.empty?

      subject = @account.empty? ? "#{@tenant}:#{@client_id}" : @account
      token_store = OpenApi::Http::KeyringTokenStore.new("graph", subject)
      authority = "https://login.microsoftonline.com/#{@tenant}/oauth2/v2.0"
      provider = OpenApi::Http::OAuth2AccessTokenProvider.new(
        token_url: "#{authority}/token",
        device_authorization_url: "#{authority}/devicecode",
        client_id: @client_id,
        client_secret: "",
        scope: @scopes,
        allowed_hosts: ["graph.microsoft.com"],
        token_store: token_store
      )
      raise "Graph device login did not return an access token" unless provider.get_authorization_token(URI.parse("https://graph.microsoft.com/"), nil)
      puts "Credentials stored securely for graph"
    end

    private def store : OpenApi::Credentials::KeyringStore
      OpenApi::Credentials::KeyringStore.new
    end
  end

  @[Clip::Doc("Login to a registry. Supports GitHub PAT.")]
  class LoginCommand
    include Clip::Mapper

    @[Clip::Argument("github")]
    property provider : String = ""

    @[Clip::Option("--pat")]
    property pat : String = ""

    def run
      if @provider == "github"
        raise "--pat is required" if @pat.empty?
        store_token(@pat)
        puts "Token stored securely for github"
      elsif @provider.empty?
        raise "Usage: openapi login github --pat TOKEN"
      else
        raise "Unknown provider: #{@provider}"
      end
    end

    def store_token(token : String, store : OpenApi::Credentials::KeyringStore = OpenApi::Credentials::KeyringStore.new)
      store.write(store.account_for("github"), token)
    end
  end

  @[Clip::Doc("Logout from a registry.")]
  class LogoutCommand
    include Clip::Mapper

    @[Clip::Argument("github")]
    property provider : String = ""

    def run
      if @provider == "github"
        remove_token
        puts "Token removed for github"
      elsif @provider.empty?
        raise "Usage: openapi logout github"
      end
    end

    def remove_token(store : OpenApi::Credentials::KeyringStore = OpenApi::Credentials::KeyringStore.new)
      store.delete(store.account_for("github"))
    end
  end

  @[Clip::Doc("Update a generated client from its lock file.")]
  class UpdateCommand
    include Clip::Mapper

    @[Clip::Option("--output", "-o")]
    property output : String = "./output"

    def run
      dir_path = File.expand_path(@output)
      lock_path = File.join(dir_path, "openapi.lock")
      raise "No lock file found at #{lock_path}. Run 'generate' first." unless File.exists?(lock_path)

      lock = JSON.parse(File.read(lock_path))
      spec_path = lock["openapi"].as_s
      client_name = lock["client_name"].as_s
      models_name = lock["models_name"].as_s
      old_hash = lock["hash"].as_s

      loader = OpenApiDocumentDownloadService.new
      new_hash = Digest::SHA256.hexdigest(loader.read(spec_path))

      if new_hash == old_hash
        puts "No changes detected — client is up to date."
        return
      end

      puts "Spec changed, regenerating..."
      doc = load_document(spec_path)
      builder = KiotaBuilder.new(client_name, models_name)
      tree = builder.create_uri_space(doc)
      builder.create_source_model(tree)

      if rn = builder.root_namespace
        Refiners::CrystalRefiner.refine(rn)
      end

      Dir.mkdir_p(dir_path)
      renderer = Codegen::CodeRenderer.new(dir_path, client_name)
      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        puts "Regenerated #{paths.size} files in #{dir_path}"
      end

      # Rewrite lock with new hash
      new_lock = {
        "openapi"     => JSON::Any.new(spec_path),
        "output"      => JSON::Any.new(dir_path),
        "client_name" => JSON::Any.new(client_name),
        "models_name" => JSON::Any.new(models_name),
        "hash"        => JSON::Any.new(new_hash),
      }
      File.write(lock_path, new_lock.to_pretty_json)
    end

    private def load_document(input : String) : OpenAPI::OpenApiDocument
      OpenApiDocumentDownloadService.new.load(input)
    end
  end
end

@[Clip::Doc("OpenAPI Crystal Code Generator")]
class OpenApiCLI
  include Clip::Mapper

  Clip.add_commands({
    "generate" => OpenApiGenerator::GenerateCommand,
    "show"     => OpenApiGenerator::ShowCommand,
    "info"     => OpenApiGenerator::InfoCommand,
    "download" => OpenApiGenerator::DownloadCommand,
    "search"   => OpenApiGenerator::SearchCommand,
    "auth"     => OpenApiGenerator::AuthCommand,
    "login"    => OpenApiGenerator::LoginCommand,
    "logout"   => OpenApiGenerator::LogoutCommand,
    "update"   => OpenApiGenerator::UpdateCommand,
  })

  def run
    puts "openapi #{OpenApi::VERSION}"
    puts
    puts "Commands:"
    puts "  generate    Generate a Crystal API client from an OpenAPI description"
    puts "  show        Display the API tree structure"
    puts "  info        Show language support and dependency information"
    puts "  download    Download an OpenAPI description from a URL"
    puts "  search      Search for OpenAPI descriptions (ApisGuru)"
    puts "  auth        Manage provider credentials securely"
    puts "  login       Legacy alias for GitHub PAT login"
    puts "  logout      Legacy alias for GitHub logout"
    puts "  update      Regenerate client when spec changes"
    puts
    puts "Usage:"
    puts "  openapi generate -d <openapi.yaml> [-o ./output] [-c ClientName] [--models-name Models] [--co]"
    puts "  openapi show     -d <openapi.yaml>"
    puts "  openapi info"
    puts "  openapi download <url> -o <output.yaml>"
    puts "  openapi search <term>"
    puts "  openapi auth login github --pat TOKEN"
    puts "  openapi auth login graph --client-id CLIENT_ID [--tenant common]"
    puts "  openapi auth status <provider> [--account ACCOUNT]"
    puts "  openapi auth import <provider> --file ./legacy-token"
  end

  def self.print_help
    puts "openapi #{OpenApi::VERSION}"
    puts
    puts "Commands:"
    puts "  generate    Generate a Crystal API client from an OpenAPI description"
    puts "  show        Display the API tree structure"
    puts "  info        Show language support and dependency information"
    puts "  download    Download an OpenAPI description from a URL"
    puts "  search      Search for OpenAPI descriptions (ApisGuru)"
    puts "  auth        Manage provider credentials securely"
    puts "  login       Legacy alias for GitHub PAT login"
    puts "  logout      Legacy alias for GitHub logout"
    puts "  update      Regenerate client when spec changes"
    puts
    puts "Usage:"
    puts "  openapi generate -d <openapi.yaml> [-o ./output] [-c ClientName] [--models-name Models] [--co]"
    puts "  openapi show     -d <openapi.yaml>"
    puts "  openapi info"
    puts "  openapi download <url> -o <output.yaml>"
    puts "  openapi search <term>"
    puts "  openapi auth login github --pat TOKEN"
    puts "  openapi auth login graph --client-id CLIENT_ID [--tenant common]"
    puts "  openapi auth status <provider> [--account ACCOUNT]"
    puts "  openapi auth import <provider> --file ./legacy-token"
  end

  def self.main
    result = OpenApiCLI.parse
    if result.responds_to?(:run)
      result.run
    elsif result.responds_to?(:help)
      puts result.help
    end
  rescue ex : Clip::Error
    if ex.is_a?(Clip::MissingCommand)
      OpenApiCLI.print_help
    else
      STDERR.puts ex.message
      if ARGV.first? == "auth"
        case {ARGV[1]?, ARGV[2]?}
        when {"login", "github"}
          STDERR.puts OpenApiGenerator::AuthCommand.github_login_help
        when {"login", "graph"}
          STDERR.puts OpenApiGenerator::AuthCommand.graph_login_help
        else
          OpenApiGenerator::AuthCommand.print_help(STDERR)
        end
      end
    end
    exit(1)
  rescue ex : Exception
    STDERR.puts "Error: #{ex.message}"
    exit(1)
  end
end

unless PROGRAM_NAME.includes?("run-spec") || PROGRAM_NAME.includes?("run-eval")
  OpenApiCLI.main
end
