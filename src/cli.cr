require "clip"
require "file_utils"
require "http/client"
require "digest/sha256"
require "json"
require "tracing"
require "./openapi"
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
      raise "input file not found: #{@input}" unless File.exists?(@input)

      doc = load_document(@input)
      builder = KiotaBuilder.new("ApiClient", "Models")
      builder.filter_paths(doc, include_patterns: @include_paths, exclude_patterns: @exclude_paths)
      tree = builder.create_uri_space(doc)

      puts tree.to_s(@max_depth.to_i)
    end

    private def load_document(input : String) : OpenAPI::OpenApiDocument
      ext = File.extname(input).downcase
      case ext
      when ".json"         then OpenAPI::OpenApiDocument.from_json_file(input)
      when ".yaml", ".yml" then OpenAPI::OpenApiDocument.from_yaml_file(input)
      else                      OpenAPI::OpenApiDocument.from_json_file(input)
      end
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
      raise "input file not found: #{@input}" unless File.exists?(@input)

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
      hash = Digest::SHA256.hexdigest(File.read(@input))
      lock = {
        "openapi"     => File.expand_path(@input),
        "output"      => File.expand_path(@output),
        "client_name" => @client_name,
        "models_name" => @models_name,
        "hash"        => hash,
      }
      File.write(File.join(dir_path, "openapi.lock"), lock.to_pretty_json)
    end

    private def load_document(input : String) : OpenAPI::OpenApiDocument
      ext = File.extname(input).downcase
      case ext
      when ".json"         then OpenAPI::OpenApiDocument.from_json_file(input)
      when ".yaml", ".yml" then OpenAPI::OpenApiDocument.from_yaml_file(input)
      else                      OpenAPI::OpenApiDocument.from_json_file(input)
      end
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
          versions = api["versions"]?.try(&.as_a?.try(&.map(&.to_s).join(", "))) || ""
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
              preferred = api["preferred"]?.to_s
              return "https://api.apis.guru/v2/specs/#{key.gsub(":", "/")}/#{preferred}/openapi.json" unless preferred.empty?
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
          h = v.as_h
          preferred = h["preferred"]?.to_s
          return "https://api.apis.guru/v2/specs/#{key.gsub(":", "/")}/#{preferred}/openapi.json" unless preferred.empty?
        end
      end
      key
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
        store_token(@pat, default_token_path)
        puts "Token stored at #{default_token_path}"
      elsif @provider.empty?
        raise "Usage: openapi login github --pat TOKEN"
      else
        raise "Unknown provider: #{@provider}"
      end
    end

    def store_token(token : String, path : String)
      Dir.mkdir_p(File.dirname(path))
      File.write(path, token)
      File.chmod(path, 0o600)
    end

    def default_token_path : String
      File.join(Dir.current, ".openapi_token")
    end
  end

  @[Clip::Doc("Logout from a registry.")]
  class LogoutCommand
    include Clip::Mapper

    @[Clip::Argument("github")]
    property provider : String = ""

    def run
      if @provider == "github"
        remove_token(default_token_path)
        puts "Token removed from #{default_token_path}"
      elsif @provider.empty?
        raise "Usage: openapi logout github"
      end
    end

    def remove_token(path : String)
      File.delete(path) if File.exists?(path)
    end

    def default_token_path : String
      File.join(Dir.current, ".openapi_token")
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

      raise "Spec file not found: #{spec_path}" unless File.exists?(spec_path)
      new_hash = Digest::SHA256.hexdigest(File.read(spec_path))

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
      ext = File.extname(input).downcase
      case ext
      when ".json"         then OpenAPI::OpenApiDocument.from_json_file(input)
      when ".yaml", ".yml" then OpenAPI::OpenApiDocument.from_yaml_file(input)
      else                      OpenAPI::OpenApiDocument.from_json_file(input)
      end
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
    puts "  login       Login to a registry (github --pat TOKEN)"
    puts "  logout      Logout from a registry"
    puts "  update      Regenerate client when spec changes"
    puts "  login       Login to a registry (github --pat TOKEN)"
    puts "  logout      Logout from a registry"
    puts "  update      Regenerate client when spec changes"
    puts
    puts "Usage:"
    puts "  openapi generate -d <openapi.yaml> [-o ./output] [-c ClientName] [--models-name Models] [--co]"
    puts "  openapi show     -d <openapi.yaml>"
    puts "  openapi info"
    puts "  openapi download <url> -o <output.yaml>"
    puts "  openapi search <term>"
    puts "  openapi login github --pat TOKEN"
    puts "  openapi logout github"
    puts "  openapi login github --pat TOKEN"
    puts "  openapi logout github"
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
    puts "  login       Login to a registry (github --pat TOKEN)"
    puts "  logout      Logout from a registry"
    puts "  update      Regenerate client when spec changes"
    puts
    puts "Usage:"
    puts "  openapi generate -d <openapi.yaml> [-o ./output] [-c ClientName] [--models-name Models] [--co]"
    puts "  openapi show     -d <openapi.yaml>"
    puts "  openapi info"
    puts "  openapi download <url> -o <output.yaml>"
    puts "  openapi search <term>"
    puts "  openapi login github --pat TOKEN"
    puts "  openapi logout github"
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
