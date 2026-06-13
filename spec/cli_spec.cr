require "./spec_helper"
require "clip"

require "../src/cli"

include OpenapiCr

describe "CLI" do
  it "shows help for generate command" do
    result = OpenapiCLI.parse(["generate", "--help"])
    result.should be_a(OpenapiCr::GenerateCommand::Help)
  end

  it "parses generate command with --input flag" do
    result = OpenapiCLI.parse(["generate", "--input", "api.json"])
    result.should be_a(OpenapiCr::GenerateCommand)
    if cmd = result.as?(OpenapiCr::GenerateCommand)
      cmd.input.should eq("api.json")
    end
  end

  it "generate command accepts --output flag" do
    result = OpenapiCLI.parse(["generate", "--input", "api.json", "--output", "/tmp/out"])
    result.should be_a(OpenapiCr::GenerateCommand)
    if cmd = result.as?(OpenapiCr::GenerateCommand)
      cmd.output.should eq("/tmp/out")
    end
  end

  it "generate command defaults output" do
    result = OpenapiCLI.parse(["generate", "--input", "api.json"])
    if cmd = result.as?(OpenapiCr::GenerateCommand)
      cmd.output.should eq("./output")
    end
  end
end
