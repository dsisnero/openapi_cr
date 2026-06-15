require "../spec_helper"
require "http"

include OpenApi::Http

describe MultipartBody do
  it "multipart_builder builds valid multipart/form-data with text fields" do
    builder = MultipartBuilder.new("boundary123")
    builder.field("name", "Alice")
    builder.field("email", "alice@example.com")
    body = builder.to_s

    body.should contain("--boundary123")
    body.should contain(%(Content-Disposition: form-data; name="name"))
    body.should contain("Alice")
    body.should contain(%(Content-Disposition: form-data; name="email"))
    body.should contain("alice@example.com")
    body.should contain("--boundary123--")
  end

  it "multipart_builder generates Content-Type header with boundary" do
    builder = MultipartBuilder.new("boundary123")
    builder.content_type.should eq(%(multipart/form-data; boundary="boundary123"))
  end

  it "body_boundary generates unique values" do
    b1 = BodyBoundary.new.to_s
    b2 = BodyBoundary.new.to_s
    b1.should_not eq(b2)
    b1.size.should be > 0
  end

  it "multipart_builder supports file parts" do
    builder = MultipartBuilder.new("boundary456")
    builder.file("file", "test.txt", "text/plain", "hello world")
    body = builder.to_s

    body.should contain(%(Content-Disposition: form-data; name="file"; filename="test.txt"))
    body.should contain("Content-Type: text/plain")
    body.should contain("hello world")
    body.should contain("--boundary456--")
  end
end
