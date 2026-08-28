require "../spec_helper"

include OpenApiGenerator

describe OpenApiDocumentDownloadService do
  it "reports a pointer-bearing NoServerEntry validation warning" do
    path = File.tempname("openapi_diagnostics", ".json")
    File.write(path, %({"openapi":"3.0.0","info":{"title":"Test","version":"1.0"},"paths":{}}))

    begin
      result = OpenApiDocumentDownloadService.new.load_with_diagnostics(path)
      result.diagnostics.map(&.pointer).should eq(["/servers"])
      result.diagnostics.first.severity.should eq(OpenApiDiagnosticSeverity::Warning)
      result.diagnostics.first.message.should contain("NoServerEntry")
    ensure
      File.delete(path) if File.exists?(path)
    end
  end

  it "suppresses only named validation warnings when disabled" do
    path = File.tempname("openapi_diagnostics_disabled", ".json")
    File.write(path, %({"openapi":"3.0.0","info":{"title":"Test","version":"1.0"},"paths":{}}))

    begin
      result = OpenApiDocumentDownloadService.new.load_with_diagnostics(path, ["NoServerEntry,GetWithBody"])
      result.diagnostics.should be_empty
    ensure
      File.delete(path) if File.exists?(path)
    end
  end

  it "keeps structural parse failures fatal and identifies their source" do
    path = File.tempname("openapi_diagnostics_invalid", ".json")
    File.write(path, "{not-json")

    begin
      expect_raises(ArgumentError, /Could not parse the OpenAPI document at #{Regex.escape(path)}/) do
        OpenApiDocumentDownloadService.new.load_with_diagnostics(path)
      end
    ensure
      File.delete(path) if File.exists?(path)
    end
  end
end
