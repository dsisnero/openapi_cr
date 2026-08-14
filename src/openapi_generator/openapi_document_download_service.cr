module OpenApiGenerator
  class OpenApiDocumentDownloadService
    def load(input : String) : OpenAPI::OpenApiDocument
      source = input.strip
      raise ArgumentError.new("input file is required (use -d or --openapi)") if source.empty?

      parse_document(read(source), source)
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
      parse_document(read_from_url(url), url)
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
      ext = File.extname(URI.parse(source).path).downcase
      case ext
      when ".yaml", ".yml"
        OpenAPI::OpenApiDocument.from_json(YAML.parse(content).to_json)
      else
        OpenAPI::OpenApiDocument.from_json(content)
      end
    rescue ex : JSON::ParseException | YAML::ParseException
      raise ArgumentError.new("Could not parse the OpenAPI document at #{source}, reason: #{ex.message}")
    end
  end
end
