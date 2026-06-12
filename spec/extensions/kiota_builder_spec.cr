require "../spec_helper"

include OpenapiCr
include OpenapiCr::Extensions

describe OpenApiUrlTreeNodeExtensions do
  describe ".namespace_from_path" do
    it "converts simple path to namespace with prefix" do
      result = OpenApiUrlTreeNodeExtensions.namespace_from_path(
        "\\users", "api"
      )
      result.should eq("api.users")
    end

    it "converts path with parameter to item" do
      result = OpenApiUrlTreeNodeExtensions.namespace_from_path(
        "\\users\\{id}", "api"
      )
      result.should eq("api.users.item")
    end

    it "handles root-level path" do
      result = OpenApiUrlTreeNodeExtensions.namespace_from_path(
        "\\", "api"
      )
      result.should eq("api.")
    end
  end

  describe ".cleanup_parameters_from_path" do
    it "cleans simple parameter" do
      result = OpenApiUrlTreeNodeExtensions.cleanup_parameters_from_path("{id}")
      result.should eq("WithId")
    end
  end

  describe ".replace_single_parameter_by_item" do
    it "replaces single parameter with item" do
      result = OpenApiUrlTreeNodeExtensions.replace_single_parameter_by_item("{id}")
      result.should eq("item")
    end

    it "keeps non-parameter segments" do
      result = OpenApiUrlTreeNodeExtensions.replace_single_parameter_by_item("users")
      result.should eq("users")
    end
  end
end

describe KiotaBuilder do
  describe "#create_uri_space" do
    it "creates URL tree from document" do
      json = %({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/users": {
            "get": {
              "operationId": "getUsers",
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      })
      doc = OpenAPI::OpenApiDocument.from_json(json)
      builder = KiotaBuilder.new("TestClient", "TestModels")
      tree = builder.create_uri_space(doc)
      tree.should_not be_nil
      tree.children.size.should eq(1)
    end
  end

  describe "#create_source_model" do
    it "builds namespace hierarchy from URL tree" do
      json = %({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/users": {
            "get": {
              "operationId": "getUsers",
              "responses": {"200": {"description": "OK"}}
            }
          },
          "/users/{id}": {
            "get": {
              "operationId": "getUser",
              "responses": {"200": {"description": "OK"}}
            }
          },
          "/users/{id}/messages": {
            "get": {
              "operationId": "getMessages",
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      })
      doc = OpenAPI::OpenApiDocument.from_json(json)
      builder = KiotaBuilder.new("TestClient", "TestModels")
      tree = builder.create_uri_space(doc)
      root_ns = builder.create_source_model(tree)

      root_ns.should_not be_nil

      client_ns = root_ns.find_namespace_by_name("TestClient")
      client_ns.should_not be_nil

      models_ns = root_ns.find_namespace_by_name("TestModels")
      models_ns.should_not be_nil

      if cn = client_ns
        cn.find_namespace_by_name("TestClient.users").should_not be_nil
        cn.find_namespace_by_name("TestClient.users.item").should_not be_nil
        cn.find_namespace_by_name("TestClient.users.item.messages").should_not be_nil
      else
        fail "client namespace not found"
      end
    end
  end
end
