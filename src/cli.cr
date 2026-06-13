require "clip"
require "./openapi_cr"

module OpenapiCr
  @[Clip::Doc("Generate a Crystal API client from an OpenAPI description.\n\nOptions:\n  -d, --openapi PATH    Path to the OpenAPI description file (required)\n  -o, --output PATH     Output directory for generated code (default: ./output)\n  -c, --client-name NAME  Client class name (default: ApiClient)\n  --models-name NAME    Models namespace name (default: Models)\n  --co, --clean-output  Remove all files from output directory before generating")]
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
      Dir.children(dir_path).each { |child| File.delete(File.join(dir_path, child)) } if @clean_output

      doc = load_document(@input)
      builder = KiotaBuilder.new(@client_name, @models_name)
      tree = builder.create_uri_space(doc)
      builder.create_source_model(tree)

      renderer = Codegen::CodeRenderer.new(dir_path)
      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        puts "Generated #{paths.size} files in #{dir_path}"
        paths.each { |path| puts "  #{path}" }
      end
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

@[Clip::Doc("OpenAPI Crystal Code Generator\n\nCommands:\n  generate  Generate a Crystal API client from an OpenAPI description")]
class OpenapiCLI
  include Clip::Mapper

  Clip.add_commands({
    "generate" => OpenapiCr::GenerateCommand,
  })

  def run
    puts "openapi_cr #{OpenapiCr::VERSION}"
    puts "Usage: openapi_cr generate -d <openapi.json> [-o ./output] [-c ApiClient] [--models-name Models] [--co]"
  end

  def self.main
    result = OpenapiCLI.parse
    if result.responds_to?(:run)
      result.run
    end
  rescue ex : Clip::Error
    STDERR.puts ex.message
    exit(1)
  rescue ex : Exception
    STDERR.puts "Error: #{ex.message}"
    exit(1)
  end
end

# Auto-run when invoked directly
unless PROGRAM_NAME.includes?("run-spec")
  OpenapiCLI.main
end
