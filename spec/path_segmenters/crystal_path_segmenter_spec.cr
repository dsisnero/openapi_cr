require "../spec_helper"

include OpenApiGenerator

describe OpenApiGenerator::PathSegmenters::CrystalPathSegmenter do
  describe "#get_path" do
    it "strips the client namespace and snake_cases dir segments and file name" do
      root_ns = CodeDOM::CodeNamespace.init_root_namespace
      ns = root_ns.add_namespace("ApiClient.serviceAnnouncement")
      klass = CodeDOM::CodeClass.new(name: "ServiceAnnouncementRequestBuilder")

      segmenter = OpenApiGenerator::PathSegmenters::CrystalPathSegmenter.new("/tmp/cps_test", "ApiClient")
      path = segmenter.get_path(ns, klass)

      path.should end_with("/service_announcement/service_announcement_request_builder.cr")
    end

    it "places the root client file at the output root (client namespace stripped)" do
      root_ns = CodeDOM::CodeNamespace.init_root_namespace
      ns = root_ns.add_namespace("ApiClient")
      klass = CodeDOM::CodeClass.new(name: "ApiClient")

      segmenter = OpenApiGenerator::PathSegmenters::CrystalPathSegmenter.new("/tmp/cps_test", "ApiClient")
      path = segmenter.get_path(ns, klass)

      path.should end_with("/api_client.cr")
      path.should_not contain("api_client/api_client")
    end

    it "puts models in a snake_case models directory" do
      root_ns = CodeDOM::CodeNamespace.init_root_namespace
      ns = root_ns.add_namespace("Models")
      klass = CodeDOM::CodeClass.new(name: "User")

      segmenter = OpenApiGenerator::PathSegmenters::CrystalPathSegmenter.new("/tmp/cps_test", "ApiClient")
      path = segmenter.get_path(ns, klass)

      path.should end_with("/models/user.cr")
    end

    it "uses the .cr file suffix" do
      segmenter = OpenApiGenerator::PathSegmenters::CrystalPathSegmenter.new("/tmp/cps_test", "ApiClient")
      segmenter.file_suffix.should eq(".cr")
    end
  end
end
