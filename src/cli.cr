require "clip"
require "./openapi_cr"

module OpenapiCr
  @[Clip::Doc("Generate a Crystal API client from an OpenAPI description")]
  class GenerateCommand
    include Clip::Mapper

    @[Clip::Option("--input")]
    property input : String = ""

    @[Clip::Option("--output")]
    property output : String = "./output"

    property client_name : String = "ApiClient"

    @[Clip::Option("--client-name")]
    def client_name=(value : String)
      @client_name = value
    end

    property models_name : String = "Models"

    @[Clip::Option("--models-name")]
    def models_name=(value : String)
      @models_name = value
    end

    def run
      raise "input file is required" if @input.empty?
      raise "input file not found: #{@input}" unless File.exists?(@input)

      doc = OpenAPI::OpenApiDocument.from_json(File.read(@input))
      builder = KiotaBuilder.new(@client_name, @models_name)
      tree = builder.create_uri_space(doc)
      builder.create_source_model(tree)

      Dir.mkdir_p(@output)
      renderer = Codegen::CodeRenderer.new(@output)

      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        paths.each do |path|
          puts "  wrote: #{path}"
        end

        OpenapiCLI.main
      end
    end
  end
end

@[Clip::Doc("OpenAPI Crystal Code Generator")]
class OpenapiCLI
  include Clip::Mapper

  Clip.add_commands({
    "generate" => OpenapiCr::GenerateCommand,
  })

  def run
    puts "openapi_cr: Crystal API client generator"
    puts ""
    puts "Usage: openapi_cr generate --input <openapi.json> [--output ./output] [--client-name ApiClient] [--models-name Models]"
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
