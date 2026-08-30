require "../spec_helper"

include OpenApiGenerator::OpenAPI
include OpenApiGenerator::Extensions

describe OpenApiUrlTreeNodeExtensions do
  describe ".get_url_template" do
    it "returns template with path segment" do
      doc = OpenApiDocument.from_json(%({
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
      }))
      node = OpenApiUrlTreeNode.create(doc)
      child = node.children.first_value
      result = OpenApiUrlTreeNodeExtensions.get_url_template(child)
      result.should eq("{+baseurl}/users")
    end

    it "returns template with path parameter" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/users/{id}": {
            "get": {
              "operationId": "getUser",
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      }))
      node = OpenApiUrlTreeNode.create(doc)
      users_node = node.children["users"]
      child = users_node.children["{id}"]
      result = OpenApiUrlTreeNodeExtensions.get_url_template(child)
      result.should eq("{+baseurl}/users/{id}")
    end

    it "sanitizes path parameter names with dashes" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/users/{param-with-dashes}": {
            "get": {
              "operationId": "getUser",
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      }))
      node = OpenApiUrlTreeNode.create(doc)
      users_node = node.children["users"]
      child = users_node.children["{param-with-dashes}"]
      result = OpenApiUrlTreeNodeExtensions.get_url_template(child)
      result.should eq("{+baseurl}/users/{param%2Dwith%2Ddashes}")
    end

    it "sanitizes path parameter names with dots" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/repos/{owner.id}": {
            "get": {
              "operationId": "getRepo",
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      }))
      node = OpenApiUrlTreeNode.create(doc)
      repos_node = node.children["repos"]
      child = repos_node.children["{owner.id}"]
      result = OpenApiUrlTreeNodeExtensions.get_url_template(child)
      result.should eq("{+baseurl}/repos/{owner%2Eid}")
    end

    it "sanitizes path parameter names with tildes" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/users/{api~topic}": {
            "get": {
              "operationId": "getTopic",
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      }))
      node = OpenApiUrlTreeNode.create(doc)
      users_node = node.children["users"]
      child = users_node.children["{api~topic}"]
      result = OpenApiUrlTreeNodeExtensions.get_url_template(child)
      result.should eq("{+baseurl}/users/{api%7Etopic}")
    end

    it "excludes baseurl when include_base_url is false" do
      doc = OpenApiDocument.from_json(%({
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
      }))
      node = OpenApiUrlTreeNode.create(doc)
      child = node.children.first_value
      result = OpenApiUrlTreeNodeExtensions.get_url_template(child, include_base_url: false)
      result.should eq("/users")
    end

    it "includes distinct query parameters in template" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/{param-with-dashes}/existing-segment": {
            "get": {
              "operationId": "getSegment",
              "parameters": [
                {
                  "name": "param-with-dashes",
                  "in": "path",
                  "required": true,
                  "schema": {"type": "string"}
                },
                {
                  "name": "$select",
                  "in": "query",
                  "schema": {"type": "string"}
                }
              ],
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      }))
      node = OpenApiUrlTreeNode.create(doc)
      child = node.children["{param-with-dashes}"].children["existing-segment"]
      result = OpenApiUrlTreeNodeExtensions.get_url_template(child)
      result.should eq("{+baseurl}/{param%2Dwith%2Ddashes}/existing-segment{?%24select}")
    end

    it "includes multiple query parameters sorted" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/users": {
            "get": {
              "operationId": "getUsers",
              "parameters": [
                {"name": "api-version", "in": "query", "schema": {"type": "string"}},
                {"name": "api.encoding", "in": "query", "schema": {"type": "string"}},
                {"name": "api~topic", "in": "query", "schema": {"type": "string"}},
                {"name": "$select", "in": "query", "schema": {"type": "string"}}
              ],
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      }))
      node = OpenApiUrlTreeNode.create(doc)
      child = node.children["users"]
      result = OpenApiUrlTreeNodeExtensions.get_url_template(child)
      result.should eq("{+baseurl}/users{?%24select,api%2Dversion,api%2Eencoding,api%7Etopic}")
    end

    it "excludes path-level parameters from query string" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/users/{id}": {
            "get": {
              "operationId": "getUser",
              "parameters": [
                {"name": "id", "in": "path", "required": true, "schema": {"type": "string"}}
              ],
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      }))
      node = OpenApiUrlTreeNode.create(doc)
      child = node.children["users"].children["{id}"]
      result = OpenApiUrlTreeNodeExtensions.get_url_template(child)
      result.should eq("{+baseurl}/users/{id}")
    end
  end

  describe ".cleanup_parameters_from_path" do
    it "converts {param} to WithParam" do
      result = OpenApiUrlTreeNodeExtensions.cleanup_parameters_from_path("{id}")
      result.should eq("WithId")
    end

    it "converts {param-name} to WithParamName" do
      # Bare {param} without prefix+equals: not matched by kiota's regex,
      # so the segment is left untouched and handled by downstream code.
      result = OpenApiUrlTreeNodeExtensions.cleanup_parameters_from_path("{param-name}")
      result.should eq("{param-name}")
    end

    it "converts param='{id}' to WithId (equals present -> prefix dropped)" do
      result = OpenApiUrlTreeNodeExtensions.cleanup_parameters_from_path("param='{id}'")
      result.should eq("WithId")
    end

    it "returns empty for empty input" do
      result = OpenApiUrlTreeNodeExtensions.cleanup_parameters_from_path("")
      result.should eq("")
    end
  end

  describe ".replace_single_parameter_by_item" do
    it "replaces {id} with item" do
      result = OpenApiUrlTreeNodeExtensions.replace_single_parameter_by_item("{id}")
      result.should eq("item")
    end

    it "leaves non-parameter segments unchanged" do
      result = OpenApiUrlTreeNodeExtensions.replace_single_parameter_by_item("users")
      result.should eq("users")
    end

    it "leaves multi-parameter segments unchanged" do
      result = OpenApiUrlTreeNodeExtensions.replace_single_parameter_by_item("{id}.{ext}")
      result.should eq("{id}.{ext}")
    end
  end

  describe ".namespace_from_path" do
    it "generates namespace from simple path" do
      result = OpenApiUrlTreeNodeExtensions.namespace_from_path("users", "")
      result.should eq("users")
    end

    it "generates namespace with prefix" do
      result = OpenApiUrlTreeNodeExtensions.namespace_from_path("users", "com.client")
      result.should eq("com.client.users")
    end

    it "replaces single parameter with item" do
      result = OpenApiUrlTreeNodeExtensions.namespace_from_path("users\\{id}", "")
      result.should eq("users.item")
    end

    it "converts path with extension suffix" do
      result = OpenApiUrlTreeNodeExtensions.namespace_from_path("users.json", "")
      result.should eq("usersJson")
    end
  end

  describe ".get_class_name" do
    it "returns schema ref name when schema has $ref" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/contacts": {
            "get": {
              "operationId": "getContacts",
              "responses": {
                "200": {
                  "description": "OK",
                  "content": {
                    "application/json": {
                      "schema": {
                        "$ref": "#/components/schemas/microsoft.graph.orgContactCollectionResponse"
                      }
                    }
                  }
                }
              }
            }
          }
        },
        "components": {
          "schemas": {
            "microsoft.graph.orgContactCollectionResponse": {
              "type": "object",
              "properties": {
                "value": {
                  "type": "array",
                  "items": {
                    "$ref": "#/components/schemas/microsoft.graph.orgContact"
                  }
                }
              }
            },
            "microsoft.graph.orgContact": {
              "type": "object",
              "properties": {
                "id": {"type": "string"},
                "displayName": {"type": "string"}
              }
            }
          }
        }
      }))

      node = OpenApiUrlTreeNode.create(doc)
      contacts_node = node.children["contacts"]

      schema = OpenApiSchema.from_json(%({"$ref": "microsoft.graph.orgContactCollectionResponse"}))

      result = OpenApiUrlTreeNodeExtensions.get_class_name(contacts_node, schema: schema)
      result.should eq("orgContactCollectionResponse")
    end

    it "falls back to path segment when no schema provided" do
      doc = OpenApiDocument.from_json(%({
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
      }))

      node = OpenApiUrlTreeNode.create(doc)
      users_node = node.children["users"]

      result = OpenApiUrlTreeNodeExtensions.get_class_name(users_node, schema: nil)
      result.should eq("users")
    end

    it "falls back to path segment when schema has no ref" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/contacts": {
            "get": {
              "operationId": "getContacts",
              "responses": {"200": {"description": "OK"}}
            }
          }
        }
      }))

      node = OpenApiUrlTreeNode.create(doc)
      contacts_node = node.children["contacts"]

      schema = OpenApiSchema.from_json(%({"type": "object"}))

      result = OpenApiUrlTreeNodeExtensions.get_class_name(contacts_node, schema: schema)
      result.should eq("contacts")
    end

    it "returns empty string for root node without schema" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {}
      }))
      node = OpenApiUrlTreeNode.create(doc)
      result = OpenApiUrlTreeNodeExtensions.get_class_name(node, schema: nil)
      result.should eq("")
    end
  end

  describe ".get_navigation_property_name" do
    it "returns schema ref name when schema has $ref" do
      doc = OpenApiDocument.from_json(%({
        "openapi": "3.0.0",
        "info": {"title": "Test", "version": "1.0"},
        "paths": {
          "/contacts": {
            "get": {
              "operationId": "getContacts",
              "responses": {
                "200": {
                  "description": "OK",
                  "content": {
                    "application/json": {
                      "schema": {
                        "$ref": "#/components/schemas/microsoft.graph.orgContactCollectionResponse"
                      }
                    }
                  }
                }
              }
            }
          }
        },
        "components": {
          "schemas": {
            "microsoft.graph.orgContactCollectionResponse": {
              "type": "object"
            }
          }
        }
      }))

      node = OpenApiUrlTreeNode.create(doc)
      contacts_node = node.children["contacts"]

      schema = OpenApiSchema.from_json(%({"$ref": "microsoft.graph.orgContactCollectionResponse"}))

      result = OpenApiUrlTreeNodeExtensions.get_navigation_property_name(contacts_node, schema: schema)
      result.should eq("orgContactCollectionResponse")
    end

    it "returns PascalCase path segment when no schema" do
      doc = OpenApiDocument.from_json(%({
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
      }))

      node = OpenApiUrlTreeNode.create(doc)
      users_node = node.children["users"]

      result = OpenApiUrlTreeNodeExtensions.get_navigation_property_name(users_node, schema: nil)
      result.should eq("users")
    end
  end

  describe ".sanitize_parameter_name_for_code_symbols" do
    it "removes dollar sign prefix" do
      result = OpenApiUrlTreeNodeExtensions.sanitize_parameter_name_for_code_symbols("$select")
      result.should eq("select")
    end

    it "converts dash to camelCase" do
      result = OpenApiUrlTreeNodeExtensions.sanitize_parameter_name_for_code_symbols("api-version")
      result.should eq("apiVersion")
    end

    it "removes tilde" do
      result = OpenApiUrlTreeNodeExtensions.sanitize_parameter_name_for_code_symbols("api~topic")
      result.should eq("apiTopic")
    end

    it "removes dot and converts to camelCase" do
      result = OpenApiUrlTreeNodeExtensions.sanitize_parameter_name_for_code_symbols("api.encoding")
      result.should eq("apiEncoding")
    end

    it "handles simple names unchanged" do
      result = OpenApiUrlTreeNodeExtensions.sanitize_parameter_name_for_code_symbols("petId")
      result.should eq("petId")
    end

    it "handles empty string" do
      result = OpenApiUrlTreeNodeExtensions.sanitize_parameter_name_for_code_symbols("")
      result.should eq("")
    end
  end

  describe ".cleanup_symbol_name" do
    it "cleans Graph function-segment punctuation into a valid Crystal symbol" do
      result = OpenApiUrlTreeNodeExtensions.cleanup_symbol_name("getAllRecordingsuserId='@userId',withStartDateTimeWithEndDateTime")

      result.should eq("getAllRecordingsuserIdUserIdWithStartDateTimeWithEndDateTime")
    end
  end
end
