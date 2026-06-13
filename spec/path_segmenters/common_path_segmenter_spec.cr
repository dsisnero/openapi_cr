require "../spec_helper"

include OpenapiGenerator

class TestPathSegmenter < OpenapiGenerator::PathSegmenters::CommonPathSegmenter
  def file_suffix : String
    ".cr"
  end

  def normalize_namespace_segment(segment_name : String) : String
    segment_name.downcase
  end

  def normalize_file_name(current_element : CodeDOM::CodeElement) : String
    current_element.name.downcase
  end
end

describe OpenapiGenerator::PathSegmenters::CommonPathSegmenter do
  describe "#get_path" do
    it "generates a file path from namespace and element" do
      root_ns = CodeDOM::CodeNamespace.init_root_namespace
      ns = root_ns.add_namespace("ApiClient.users")
      klass = CodeDOM::CodeClass.new(name: "UsersRequestBuilder")

      segmenter = TestPathSegmenter.new("/tmp/test_output", "ApiClient")
      path = segmenter.get_path(ns, klass)

      path.should contain("users")
      path.should contain("usersrequestbuilder.cr")
    end

    it "generates namespace directory path" do
      root_ns = CodeDOM::CodeNamespace.init_root_namespace
      ns = root_ns.add_namespace("ApiClient.models")
      klass = CodeDOM::CodeClass.new(name: "User")

      segmenter = TestPathSegmenter.new("/tmp/test_output", "ApiClient")
      path = segmenter.get_path(ns, klass)
      path.should contain("models/user.cr")
    end
  end
end
