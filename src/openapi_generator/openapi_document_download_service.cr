module OpenApiGenerator
  enum OpenApiDiagnosticSeverity
    Warning
    Error
  end

  struct OpenApiDiagnostic
    getter severity : OpenApiDiagnosticSeverity
    getter pointer : String
    getter message : String

    def initialize(@severity : OpenApiDiagnosticSeverity, @pointer : String, @message : String)
    end
  end

  class OpenApiDocumentLoadResult
    getter document : OpenAPI::OpenApiDocument
    getter diagnostics : Array(OpenApiDiagnostic)

    def initialize(@document : OpenAPI::OpenApiDocument, @diagnostics : Array(OpenApiDiagnostic))
    end
  end

  class OpenApiDocumentDownloadService
    def load(input : String, disabled_validation_rules : Array(String) = [] of String) : OpenAPI::OpenApiDocument
      load_with_diagnostics(input, disabled_validation_rules).document
    end

    def load_with_diagnostics(input : String, disabled_validation_rules : Array(String) = [] of String) : OpenApiDocumentLoadResult
      source = input.strip
      raise ArgumentError.new("input file is required (use -d or --openapi)") if source.empty?

      document = parse_json_document(read(source), source)
      resolve_external_references(document, source)
      parsed_document = OpenAPI::OpenApiDocument.from_json(document.to_json)
      OpenApiDocumentLoadResult.new(parsed_document, validate(parsed_document, disabled_validation_rules))
    end

    def load_from_file(path : String) : OpenAPI::OpenApiDocument
      ext = File.extname(path).downcase
      case ext
      when ".json"
        OpenAPI::OpenApiDocument.from_json_file(path)
      when ".yaml", ".yml"
        OpenAPI::OpenApiDocument.from_yaml_file(path)
      else
        raise "Unsupported file format: #{ext}. Expected .json, .yaml, or .yml"
      end
    end

    def load_from_url(url : String) : OpenAPI::OpenApiDocument
      load(url)
    end

    def read(input : String) : String
      source = input.strip
      return read_from_url(source) if remote_url?(source)

      File.read(source)
    rescue ex : IO::Error
      raise ArgumentError.new("Could not open the file at #{source}, reason: #{ex.message}")
    end

    private def read_from_url(url : String) : String
      response = HTTP::Client.get(url)
      unless response.success?
        raise ArgumentError.new("Could not download the file at #{url}, reason: HTTP #{response.status_code}")
      end

      response.body
    rescue ex : Socket::Error | IO::Error
      raise ArgumentError.new("Could not download the file at #{url}, reason: #{ex.message}")
    end

    private def remote_url?(input : String) : Bool
      uri = URI.parse(input)
      uri.scheme == "http" || uri.scheme == "https"
    rescue URI::Error
      false
    end

    private def parse_document(content : String, source : String) : OpenAPI::OpenApiDocument
      OpenAPI::OpenApiDocument.from_json(parse_json_document(content, source).to_json)
    end

    private def parse_json_document(content : String, source : String) : JSON::Any
      ext = File.extname(URI.parse(source).path).downcase
      case ext
      when ".yaml", ".yml"
        JSON.parse(YAML.parse(content).to_json)
      else
        JSON.parse(content)
      end
    rescue ex : JSON::ParseException | YAML::ParseException
      raise ArgumentError.new("Could not parse the OpenAPI document at #{source}, reason: #{ex.message}")
    end

    private def resolve_external_references(root : JSON::Any, source : String) : Nil
      cache = {source => root} of String => JSON::Any
      resolve_node(root, source, root.as_h, cache, Set(String).new)
    end

    private def resolve_node(node : JSON::Any, source : String, root : Hash(String, JSON::Any), cache : Hash(String, JSON::Any), resolving : Set(String)) : Nil
      case value = node.raw
      when Hash
        if reference = value["$ref"]?.try(&.as_s?)
          if local_reference = resolve_external_reference(reference, source, root, cache, resolving)
            value["$ref"] = JSON::Any.new(local_reference)
          end
        end
        value.each_value { |child| resolve_node(child, source, root, cache, resolving) }
      when Array
        value.each { |child| resolve_node(child, source, root, cache, resolving) }
      end
    end

    private def resolve_external_reference(reference : String, source : String, root : Hash(String, JSON::Any), cache : Hash(String, JSON::Any), resolving : Set(String)) : String?
      path, fragment = reference.split("#", 2)
      return nil if path.empty? || fragment.nil?
      parts = fragment.to_s.split('/').reject(&.empty?)
      return nil unless parts.size == 3 && parts[0] == "components"

      target_source = resolve_source_path(path, source)
      reference_key = "#{target_source}##{fragment}"
      return "#/components/#{parts[1]}/#{parts[2]}" if resolving.includes?(reference_key)

      target = cache[target_source]? || begin
        loaded = parse_json_document(read(target_source), target_source)
        cache[target_source] = loaded
        loaded
      rescue ex : ArgumentError
        raise ArgumentError.new("Could not resolve external reference #{reference} from #{source}, reason: #{ex.message}")
      end

      resolving << reference_key
      begin
        resolve_node(target, target_source, root, cache, resolving)
        target_components = target.as_h["components"]?.try(&.as_h?)
        target_bucket = target_components.try { |components| components[parts[1]]?.try(&.as_h?) }
        definition = target_bucket.try(&.[parts[2]]?)
        raise ArgumentError.new("Could not resolve external reference #{reference} from #{source}") unless definition

        root_components = root["components"]?.try(&.as_h?) || begin
          components = {} of String => JSON::Any
          root["components"] = JSON::Any.new(components)
          components
        end
        root_bucket = root_components[parts[1]]?.try(&.as_h?) || begin
          bucket = {} of String => JSON::Any
          root_components[parts[1]] = JSON::Any.new(bucket)
          bucket
        end
        root_bucket[parts[2]] ||= JSON.parse(definition.to_json)
        "#/components/#{parts[1]}/#{parts[2]}"
      ensure
        resolving.delete(reference_key)
      end
    end

    private def resolve_source_path(path : String, source : String) : String
      return path if remote_url?(path)
      return File.expand_path(path, File.dirname(source)) unless remote_url?(source)

      URI.parse(source).resolve(path).to_s
    end

    private def validate(document : OpenAPI::OpenApiDocument, disabled_rules : Array(String)) : Array(OpenApiDiagnostic)
      disabled = disabled_rules.flat_map(&.split(',')).map(&.strip)
      return [] of OpenApiDiagnostic if disabled.any? { |rule| rule == "All" || rule == "*" }

      diagnostics = [] of OpenApiDiagnostic
      unless disabled.includes?("NoServerEntry") || document.servers.try { |servers| !servers.empty? }
        diagnostics << OpenApiDiagnostic.new(
          OpenApiDiagnosticSeverity::Warning,
          "/servers",
          "OpenAPI document does not define a server entry (NoServerEntry)"
        )
      end
      diagnostics
    end
  end
end
