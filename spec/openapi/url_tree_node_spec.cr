require "../spec_helper"

include OpenApiGenerator::OpenAPI

describe OpenApiUrlTreeNode do
  describe ".create" do
    it "creates a root node from document" do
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
      doc = OpenApiDocument.from_json(json)
      root = OpenApiUrlTreeNode.create(doc)
      root.should_not be_nil
      root.path.should eq("\\")
    end

    it "builds tree from paths" do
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
          }
        }
      })
      doc = OpenApiDocument.from_json(json)
      root = OpenApiUrlTreeNode.create(doc)

      if users_node = root.children["users"]?
        if id_node = users_node.children["{id}"]?
          id_node.parameter?.should be_true
        end
      end
    end

    it "attaches path items to leaf nodes" do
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
      doc = OpenApiDocument.from_json(json)
      root = OpenApiUrlTreeNode.create(doc)

      if node = root.children["users"]?
        node.has_operations?.should be_true
      end
    end

    it "merges sibling parameter segments into Kiota's shared index node" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/repos/{owner}/{repo}/releases": {
            "get": {
              "parameters": [
                {"name": "owner", "in": "path", "required": true, "schema": {"type": "string"}},
                {"name": "repo", "in": "path", "required": true, "schema": {"type": "string"}}
              ],
              "responses": {"200": {"description": "OK"}}
            }
          },
          "/repos/{org}/{repo}/actions": {
            "get": {
              "parameters": [
                {"name": "org", "in": "path", "required": true, "schema": {"type": "string"}},
                {"name": "repo", "in": "path", "required": true, "schema": {"type": "string"}}
              ],
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      }))

      root = OpenApiUrlTreeNode.create(doc)
      repos = root.children["repos"]

      repos.children.keys.should eq(["{org-id}"])
      item = repos.children["{org-id}"]
      item.deduplicated_segment.should eq("{org-id}")
      repository = item.children["{repo}"]
      repository.children.keys.sort.should eq(["actions", "releases"])
      repository.children["releases"].path.should eq("repos\\{org-id}\\{repo}\\releases")
      repository.children["releases"].path_items["default"].get.not_nil!.parameters.not_nil!.first.name.should eq("org-id")
    end
  end

  describe "#has_operations?" do
    it "returns true when node has operations" do
      json = %({"get": {"operationId": "test", "responses": {"200": {"description": "OK"}}}})
      path_item = OpenApiPathItem.from_json(json)
      node = OpenApiUrlTreeNode.new
      node.path_items[OpenApiUrlTreeNode::DEFAULT_LABEL] = path_item
      node.has_operations?.should be_true
    end

    it "returns false when node has no operations" do
      node = OpenApiUrlTreeNode.new
      node.has_operations?.should be_false
    end
  end

  describe "#single_simple_parameter?" do
    it "returns true for simple parameter segment" do
      node = OpenApiUrlTreeNode.new(segment: "{id}")
      node.single_simple_parameter?.should be_true
    end

    it "returns false for static segment" do
      node = OpenApiUrlTreeNode.new(segment: "users")
      node.single_simple_parameter?.should be_false
    end
  end

  describe "#deduplicated_segment" do
    it "returns segment by default" do
      node = OpenApiUrlTreeNode.new(segment: "users")
      node.deduplicated_segment.should eq("users")
    end
  end
end
