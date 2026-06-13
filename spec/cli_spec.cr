require "./spec_helper"
require "clip"
require "../src/cli"

describe "CLI" do
  describe "generate command" do
    it "parses --output / -o" do
      result = OpenapiCLI.parse(["generate", "-o", "/tmp/out"])
      if cmd = result.as?(OpenapiCr::GenerateCommand)
        cmd.output.should eq("/tmp/out")
      end
    end

    it "parses --client-name / -c" do
      result = OpenapiCLI.parse(["generate", "-c", "MyClient", "-d", "api.json"])
      if cmd = result.as?(OpenapiCr::GenerateCommand)
        cmd.client_name.should eq("MyClient")
      end
    end

    it "parses --models-name" do
      result = OpenapiCLI.parse(["generate", "--models-name", "Entities", "-d", "api.json"])
      if cmd = result.as?(OpenapiCr::GenerateCommand)
        cmd.models_name.should eq("Entities")
      end
    end

    it "parses --clean-output / --co" do
      result = OpenapiCLI.parse(["generate", "--co", "-d", "api.json"])
      if cmd = result.as?(OpenapiCr::GenerateCommand)
        cmd.clean_output?.should be_true
      end
    end

    it "parses full generate command" do
      result = OpenapiCLI.parse([
        "generate",
        "-d", "api.json",
        "-o", "./generated",
        "-c", "MyApi",
        "--models-name", "Domain",
        "--co",
      ])
      if cmd = result.as?(OpenapiCr::GenerateCommand)
        cmd.input.should eq("api.json")
        cmd.output.should eq("./generated")
        cmd.client_name.should eq("MyApi")
        cmd.models_name.should eq("Domain")
        cmd.clean_output?.should be_true
      end
    end
  end

  describe "help" do
    it "shows help for root command" do
      result = OpenapiCLI.parse(["--help"])
      result.should be_a(OpenapiCLI::Help)
    end

    it "shows help for generate command" do
      result = OpenapiCLI.parse(["generate", "--help"])
      result.should be_a(OpenapiCr::GenerateCommand::Help)
    end
  end
end
