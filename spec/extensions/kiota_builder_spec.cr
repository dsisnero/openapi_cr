require "../spec_helper"

include OpenApiGenerator

describe KiotaBuilder do
  it "creates model class from component schema" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test Service", "version": "1.0.0"},
      "paths": {
        "/users": {
          "get": {
            "operationId": "getUsers",
            "responses": {
              "200": {
                "description": "OK",
                "content": {
                  "application/json": {
                    "schema": {"$ref": "#/components/schemas/User"}
                  }
                }
              }
            }
          }
        }
      },
      "components": {
        "schemas": {
          "User": {
            "type": "object",
            "properties": {
              "id": {"type": "string"},
              "name": {"type": "string"},
              "age": {"type": "integer", "format": "int32"}
            }
          }
        }
      }
    })
    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("ApiClient", "models")

    tree = builder.create_uri_space(doc)
    tree.children.size.should eq(1)

    root_ns = builder.create_source_model(tree)
    root_ns.should_not be_nil

    if models_ns = builder.models_namespace
      user_class = models_ns.find_child_by_name("User", find_in_child_elements: false)
      user_class.should_not be_nil
      if uc = user_class
        uc.should be_a(CodeDOM::CodeClass)
        klass = uc.as(CodeDOM::CodeClass)
        klass.properties.size.should eq(3)
        prop_names = klass.properties.map(&.name)
        prop_names.should contain("id")
        prop_names.should contain("name")
        prop_names.should contain("age")
      end
    end
  end

  it "creates request builder class hierarchy from paths" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test API", "version": "1.0.0"},
      "paths": {
        "/users": {
          "get": {
            "operationId": "getUsers",
            "responses": {
              "200": {
                "description": "OK",
                "content": {
                  "application/json": {
                    "schema": {"type": "array", "items": {"type": "string"}}
                  }
                }
              }
            }
          }
        },
        "/users/{id}": {
          "get": {
            "operationId": "getUser",
            "responses": {
              "200": {
                "description": "OK",
                "content": {
                  "application/json": {
                    "schema": {"$ref": "#/components/schemas/User"}
                  }
                }
              }
            }
          }
        }
      },
      "components": {
        "schemas": {
          "User": {
            "type": "object",
            "properties": {
              "id": {"type": "string"},
              "name": {"type": "string"}
            }
          }
        }
      }
    })
    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("ApiClient", "models")

    tree = builder.create_uri_space(doc)
    root_ns = builder.create_source_model(tree)

    client_ns = root_ns.find_namespace_by_name("ApiClient")
    client_ns.should_not be_nil

    if cn = client_ns
      users_ns = cn.find_namespace_by_name("ApiClient.users")
      users_ns.should_not be_nil

      item_ns = cn.find_namespace_by_name("ApiClient.users.item")
      item_ns.should_not be_nil
    end

    if mn = builder.models_namespace
      user_class = mn.find_child_by_name("User", find_in_child_elements: false)
      user_class.should_not be_nil
    end
  end

  it "creates model classes with typed properties" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {"/customers": {"get": {"operationId": "getCustomer", "responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/Customer"}}}}}}}},
      "components": {
        "schemas": {
          "Customer": {
            "type": "object",
            "properties": {
              "id": {"type": "string"},
              "isActive": {"type": "boolean"},
              "score": {"type": "number", "format": "double"},
              "tags": {
                "type": "array",
                "items": {"type": "string"}
              }
            }
          }
        }
      }
    })
    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("Client", "models")

    tree = builder.create_uri_space(doc)
    builder.create_source_model(tree)

    if mn = builder.models_namespace
      customer = mn.find_child_by_name("Customer", find_in_child_elements: false)
      customer.should_not be_nil
      if cust = customer
        klass = cust.as(CodeDOM::CodeClass)

        id_prop = klass.properties.find { |prop| prop.name == "id" }
        id_prop.should_not be_nil
        if idp = id_prop
          idp.type.should_not be_nil
          if idt = idp.type
            idt.name.should eq("string")
          end
        end

        active_prop = klass.properties.find { |prop| prop.name == "isActive" }
        active_prop.should_not be_nil
        if ap = active_prop
          ap.type.should_not be_nil
          if apt = ap.type
            apt.name.should eq("boolean")
          end
        end

        tags_prop = klass.properties.find { |prop| prop.name == "tags" }
        tags_prop.should_not be_nil
        if tp = tags_prop
          tp.type.should_not be_nil
          if tpt = tp.type
            tpt.name.should eq("array")
            tpt.collection_kind.should eq(CodeDOM::CodeTypeCollectionKind::Array)
          end
        end
      end
    end
  end

  it "creates request builder classes with properties for child nodes" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users": {
          "get": {
            "operationId": "getUsers",
            "responses": {"200": {"description": "OK"}}
          }
        },
        "/groups": {
          "get": {
            "operationId": "getGroups",
            "responses": {"200": {"description": "OK"}}
          }
        }
      }
    })
    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("ApiClient", "models")
    tree = builder.create_uri_space(doc)
    root_ns = builder.create_source_model(tree)

    client_ns = root_ns.find_namespace_by_name("ApiClient")
    client_ns.should_not be_nil

    if cn = client_ns
      api_class = cn.find_child_by_name("ApiClient", find_in_child_elements: false)
      api_class.should_not be_nil

      if ac = api_class
        klass = ac.as(CodeDOM::CodeClass)
        klass.kind.should eq(CodeDOM::CodeClassKind::RequestBuilder)
        klass.properties.size.should eq(5)

        users_prop = klass.properties.find { |prop| prop.name == "users" }
        users_prop.should_not be_nil
        if up = users_prop
          up.kind.should eq(CodeDOM::CodePropertyKind::RequestBuilder)
          up.type.should_not be_nil
          if ut = up.type
            ut.name.should eq("UsersRequestBuilder")
          end
        end
      end
    end
  end

  it "creates request builder classes recursively" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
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
    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("ApiClient", "models")
    tree = builder.create_uri_space(doc)
    root_ns = builder.create_source_model(tree)

    users_ns = root_ns.find_namespace_by_name("ApiClient.users")
    users_ns.should_not be_nil

    if un = users_ns
      users_class = un.find_child_by_name("UsersRequestBuilder", find_in_child_elements: false)
      users_class.should_not be_nil

      if uc = users_class
        klass = uc.as(CodeDOM::CodeClass)
        klass.kind.should eq(CodeDOM::CodeClassKind::RequestBuilder)

        children = klass.get_child_elements(inner_only: true)
        indexer = children.find { |elem| elem.is_a?(CodeDOM::CodeIndexer) }
        indexer.should_not be_nil
      end
    end
  end

  it "creates operation methods for path items" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users": {
          "get": {
            "operationId": "getUsers",
            "summary": "Get all users",
            "responses": {
              "200": {
                "description": "OK",
                "content": {
                  "application/json": {
                    "schema": {"$ref": "#/components/schemas/User"}
                  }
                }
              }
            }
          },
          "post": {
            "operationId": "createUser",
            "summary": "Create a user",
            "responses": {
              "201": {
                "description": "Created",
                "content": {
                  "application/json": {
                    "schema": {"$ref": "#/components/schemas/User"}
                  }
                }
              }
            }
          }
        }
      },
      "components": {
        "schemas": {
          "User": {
            "type": "object",
            "properties": {"id": {"type": "string"}, "name": {"type": "string"}}
          }
        }
      }
    })
    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("ApiClient", "models")
    tree = builder.create_uri_space(doc)
    root_ns = builder.create_source_model(tree)

    users_ns = root_ns.find_namespace_by_name("ApiClient.users")
    users_ns.should_not be_nil

    if un = users_ns
      users_class = un.find_child_by_name("UsersRequestBuilder", find_in_child_elements: false)
      users_class.should_not be_nil

      if uc = users_class
        klass = uc.as(CodeDOM::CodeClass)
        methods = klass.methods
        methods.size.should eq(3)

        get_method = methods.find { |meth| meth.name == "Get" }
        get_method.should_not be_nil
        if gm = get_method
          gm.kind.should eq(CodeDOM::CodeMethodKind::RequestExecutor)
          gm.http_method.should eq(CodeDOM::HttpMethod::Get)
          gm.return_type.should_not be_nil
        end

        post_method = methods.find { |meth| meth.name == "Post" }
        post_method.should_not be_nil
        if pm = post_method
          pm.kind.should eq(CodeDOM::CodeMethodKind::RequestGenerator)
          pm.http_method.should eq(CodeDOM::HttpMethod::Post)
        end
      end
    end
  end
end

describe "Path filtering" do
  it "distinguishes Kiota root-path selectors from a method-only selector" do
    root_document = -> {
      OpenAPI::OpenApiDocument.from_json(%({
        "openapi": "3.0.1",
        "info": {"title": "Test", "version": "1.0.0"},
        "paths": {"/": {"get": {"responses": {"200": {"description": "OK"}}}}}
      }))
    }

    method_only = root_document.call
    KiotaBuilder.new.filter_paths(method_only, include_patterns: ["#GET"])
    method_only.paths.not_nil!.should be_empty

    root_path = root_document.call
    KiotaBuilder.new.filter_paths(root_path, include_patterns: ["/#GET"])
    root_path.paths.not_nil!.keys.should eq(["/"])
  end

  it "matches Kiota single- and recursive-wildcard operation selectors" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users/{id}/messages": {
          "get": {"responses": {"200": {"description": "OK"}}},
          "patch": {"responses": {"204": {"description": "OK"}}},
          "post": {"responses": {"201": {"description": "OK"}}},
          "put": {"responses": {"204": {"description": "OK"}}}
        },
        "/users/{id}/mail/messages": {
          "get": {"responses": {"200": {"description": "OK"}}},
          "post": {"responses": {"201": {"description": "OK"}}}
        },
        "/groups": {"get": {"responses": {"200": {"description": "OK"}}}}
      }
    }))
    builder = KiotaBuilder.new

    builder.filter_paths(doc,
      include_patterns: ["/users/*/messages*#get,PATCH", "/users/**#POST"])

    paths = doc.paths.not_nil!
    paths["/users/{id}/messages"].operations.keys.sort.should eq(["GET", "PATCH", "POST"])
    paths["/users/{id}/mail/messages"].operations.keys.should eq(["POST"])
    paths.has_key?("/groups").should be_false
  end

  it "includes only paths matching include pattern" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users": {"get": {"operationId": "getUsers", "responses": {"200": {"description": "OK"}}}},
        "/repos": {"get": {"operationId": "getRepos", "responses": {"200": {"description": "OK"}}}},
        "/gists": {"get": {"operationId": "getGists", "responses": {"200": {"description": "OK"}}}}
      }
    })
    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("ApiClient", "models")
    builder.filter_paths(doc, include_patterns: ["/users", "/repos"])

    paths = doc.paths
    paths.should_not be_nil
    if p = paths
      p.has_key?("/users").should be_true
      p.has_key?("/repos").should be_true
      p.has_key?("/gists").should be_false
    end
  end

  it "matches Kiota operation include and exclude filters" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users/{id}/messages": {
          "get": {"operationId": "getMessages", "responses": {"200": {"description": "OK"}}},
          "post": {"operationId": "postMessages", "responses": {"200": {"description": "OK"}}},
          "delete": {"operationId": "deleteMessages", "responses": {"204": {"description": "OK"}}}
        },
        "/groups": {"get": {"operationId": "getGroups", "responses": {"200": {"description": "OK"}}}}
      }
    })
    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("ApiClient", "models")

    builder.filter_paths(
      doc,
      include_patterns: ["/users/*/messages#GET,post"],
      exclude_patterns: ["/users/{id}/messages#POST"],
    )

    paths = doc.paths.not_nil!
    paths.has_key?("/groups").should be_false
    messages = paths["/users/{id}/messages"]
    messages.operations.keys.should eq(["GET"])
  end

  it "keeps a path for an operation-specific include when broader includes do not match" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users": {
          "get": {"operationId": "getUsers", "responses": {"200": {"description": "OK"}}},
          "post": {"operationId": "postUsers", "responses": {"200": {"description": "OK"}}}
        },
        "/groups": {"get": {"operationId": "getGroups", "responses": {"200": {"description": "OK"}}}}
      }
    })
    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("ApiClient", "models")

    builder.filter_paths(doc, include_patterns: ["/groups", "/users#POST"])

    paths = doc.paths.not_nil!
    paths["/users"].operations.keys.should eq(["POST"])
    paths["/groups"].operations.keys.should eq(["GET"])
  end

  describe "inheritance" do
    it "skips @-prefixed properties for child classes (inherited discriminator)" do
      json = %({
        "openapi": "3.0.1",
        "info": {"title": "Test", "version": "1.0.0"},
        "paths": {"/entities": {"get": {"operationId": "getEntity", "responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/Entity"}}}}}}}},
        "components": {
          "schemas": {
            "Entity": {
              "type": "object",
              "discriminator": {
                "propertyName": "@odata.type",
                "mapping": {"#microsoft.graph.accessPackage": "#/components/schemas/AccessPackage"}
              },
              "required": ["@odata.type"],
              "properties": {
                "@odata.type": {"type": "string"},
                "id": {"type": "string"}
              }
            },
            "AccessPackage": {
              "allOf": [
                {"$ref": "#/components/schemas/Entity"},
                {
                  "type": "object",
                  "properties": {
                    "@odata.type": {"type": "string"},
                    "displayName": {"type": "string"}
                  }
                }
              ]
            }
          }
        }
      })
      doc = OpenAPI::OpenApiDocument.from_json(json)
      builder = KiotaBuilder.new("Client", "Models")
      tree = builder.create_uri_space(doc)
      builder.create_source_model(tree)

      mn = builder.models_namespace
      mn.should_not be_nil

      if models = mn
        entity = models.find_child_by_name("Entity", find_in_child_elements: false)
        entity.should_not be_nil
        if e = entity
          e_klass = e.as(CodeDOM::CodeClass)
          e_klass.parent_class_name.should eq("")
          e_props = e_klass.properties.map(&.name)
          e_props.should contain("odata_type")
          e_props.should contain("id")
          e_klass.discriminator_mapping.should eq({"microsoft.graph.accessPackage" => "AccessPackage"})
        end

        access = models.find_child_by_name("AccessPackage", find_in_child_elements: false)
        access.should_not be_nil
        if a = access
          a_klass = a.as(CodeDOM::CodeClass)
          a_klass.parent_class_name.should eq("Entity")
          a_props = a_klass.properties.map(&.name)
          a_props.should contain("displayName")
          a_props.should_not contain("odata_type")
        end
      end
    end
  end
end

describe "Model trimming" do
  it "stops recursive property creation at Kiota's model depth limit" do
    schemas = (0...51).map do |index|
      next_property = if index < 50
                        %({"next":{"$ref":"#/components/schemas/Node#{index + 1}"}})
                      else
                        %({"value":{"type":"string"}})
                      end
      %("Node#{index}":{"type":"object","properties":#{next_property}})
    end.join(",")
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi":"3.0.1", "info":{"title":"Depth","version":"1"},
      "paths":{"/nodes":{"get":{"responses":{"200":{"description":"OK","content":{"application/json":{"schema":{"$ref":"#/components/schemas/Node0"}}}}}}}},
      "components":{"schemas":{#{schemas}}}
    }))

    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    terminal = builder.models_namespace.not_nil!.find_child_by_name("Node50", find_in_child_elements: false).as(CodeDOM::CodeClass)

    terminal.properties.should be_empty
  end

  it "rebuilds component declarations for each source model" do
    first = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "First", "version": "1"},
      "paths": {"/first": {"get": {"responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/FirstModel"}}}}}}}},
      "components": {"schemas": {"FirstModel": {"type": "object"}}}
    }))
    second = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Second", "version": "1"},
      "paths": {"/second": {"get": {"responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/SecondModel"}}}}}}}},
      "components": {"schemas": {"SecondModel": {"type": "object"}}}
    }))
    builder = KiotaBuilder.new("Client", "Models")

    builder.create_source_model(builder.create_uri_space(first))
    builder.create_source_model(builder.create_uri_space(second))
    models = builder.models_namespace.not_nil!

    models.find_child_by_name("FirstModel", find_in_child_elements: false).should be_nil
    models.find_child_by_name("SecondModel", find_in_child_elements: false).should_not be_nil
  end

  it "materializes only component models reached from operations" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users": {"get": {"operationId": "getUsers", "responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/User"}}}}}}},
        "/health": {"get": {"operationId": "getHealth", "responses": {"204": {"description": "OK"}}}}
      },
      "components": {"schemas": {
        "User": {"type": "object", "properties": {"id": {"type": "string"}}},
        "Unused": {"type": "object", "properties": {"value": {"type": "string"}}}
      }}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    models = builder.models_namespace.not_nil!

    models.find_child_by_name("User", find_in_child_elements: false).should_not be_nil
    models.find_child_by_name("Unused", find_in_child_elements: false).should be_nil
  end

  it "keeps models reachable from retained operations and removes unrelated components" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users": {"get": {"operationId": "getUsers", "responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/User"}}}}}}}
      },
      "components": {"schemas": {
        "Base": {"type": "object"},
        "User": {"allOf": [{"$ref": "#/components/schemas/Base"}, {"type": "object", "properties": {"detail": {"$ref": "#/components/schemas/Detail"}}}]},
        "DerivedUser": {"allOf": [{"$ref": "#/components/schemas/User"}, {"type": "object"}]},
        "Detail": {"type": "object"},
        "Unused": {"type": "object"}
      }}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    builder.filter_paths(doc, include_patterns: ["/users#GET"])
    root = builder.create_source_model(builder.create_uri_space(doc))
    models = builder.models_namespace.not_nil!

    models.find_child_by_name("Base", find_in_child_elements: false).should_not be_nil
    models.find_child_by_name("User", find_in_child_elements: false).should_not be_nil
    models.find_child_by_name("DerivedUser", find_in_child_elements: false).should_not be_nil
    models.find_child_by_name("Detail", find_in_child_elements: false).should_not be_nil
    models.find_child_by_name("Unused", find_in_child_elements: false).should be_nil
    root.should_not be_nil
  end

  it "removes sibling discriminator mappings not reachable from the retained model" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users": {"get": {"responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/User"}}}}}}}
      },
      "components": {"schemas": {
        "DirectoryObject": {"type": "object", "discriminator": {"propertyName": "@type", "mapping": {"#user": "#/components/schemas/User", "#group": "#/components/schemas/Group"}}},
        "User": {"allOf": [{"$ref": "#/components/schemas/DirectoryObject"}, {"type": "object"}]},
        "Group": {"allOf": [{"$ref": "#/components/schemas/DirectoryObject"}, {"type": "object"}]}
      }}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    models = builder.models_namespace.not_nil!

    directory_object = models.find_child_by_name("DirectoryObject", find_in_child_elements: false).as(CodeDOM::CodeClass)
    models.find_child_by_name("User", find_in_child_elements: false).should_not be_nil
    models.find_child_by_name("Group", find_in_child_elements: false).should be_nil
    directory_object.discriminator_mapping.should eq({"user" => "User"})
  end

  it "materializes recursive response-model closure without unrelated siblings" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/nodes": {"get": {"responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/NodeA"}}}}}}}
      },
      "components": {"schemas": {
        "NodeA": {"type": "object", "properties": {"next": {"$ref": "#/components/schemas/NodeB"}}},
        "NodeB": {"type": "object", "properties": {"back": {"$ref": "#/components/schemas/NodeA"}}},
        "Unused": {"type": "object", "properties": {"value": {"type": "string"}}}
      }}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    models = builder.models_namespace.not_nil!

    node_a = models.find_child_by_name("NodeA", find_in_child_elements: false).as(CodeDOM::CodeClass)
    node_b = models.find_child_by_name("NodeB", find_in_child_elements: false).as(CodeDOM::CodeClass)
    models.find_child_by_name("Unused", find_in_child_elements: false).should be_nil
    node_a.properties.find { |property| property.name == "next" }.not_nil!.type.not_nil!.name.should eq("NodeB")
    node_b.properties.find { |property| property.name == "back" }.not_nil!.type.not_nil!.name.should eq("NodeA")
  end

  it "materializes discriminator-mapped derived closure without unmapped sibling expansion" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/directory": {"get": {"responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/DirectoryObject"}}}}}}}
      },
      "components": {"schemas": {
        "DirectoryObject": {
          "type": "object",
          "discriminator": {"propertyName": "@type", "mapping": {"#user": "#/components/schemas/User"}}
        },
        "User": {
          "allOf": [
            {"$ref": "#/components/schemas/DirectoryObject"},
            {"type": "object", "properties": {"manager": {"$ref": "#/components/schemas/SharedPerson"}}}
          ]
        },
        "Group": {
          "allOf": [
            {"$ref": "#/components/schemas/DirectoryObject"},
            {"type": "object", "properties": {"members": {"$ref": "#/components/schemas/UnmappedResource"}}}
          ]
        },
        "SharedPerson": {"type": "object", "properties": {"name": {"type": "string"}}},
        "UnmappedResource": {"type": "object"},
        "Unused": {"type": "object"}
      }}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    models = builder.models_namespace.not_nil!

    directory_object = models.find_child_by_name("DirectoryObject", find_in_child_elements: false).as(CodeDOM::CodeClass)
    models.find_child_by_name("User", find_in_child_elements: false).should_not be_nil
    models.find_child_by_name("SharedPerson", find_in_child_elements: false).should_not be_nil
    models.find_child_by_name("Group", find_in_child_elements: false).should be_nil
    models.find_child_by_name("UnmappedResource", find_in_child_elements: false).should be_nil
    models.find_child_by_name("Unused", find_in_child_elements: false).should be_nil
    directory_object.discriminator_mapping.should eq({"user" => "User"})
  end

  it "shares response-model closure across operations without unrelated siblings" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/people": {"get": {"responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/Person"}}}}}}},
        "/teams": {"get": {"responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/Team"}}}}}}}
      },
      "components": {"schemas": {
        "Person": {"type": "object", "properties": {"shared": {"$ref": "#/components/schemas/SharedContext"}}},
        "Team": {"type": "object", "properties": {"shared": {"$ref": "#/components/schemas/SharedContext"}}},
        "SharedContext": {"type": "object", "properties": {"parent": {"$ref": "#/components/schemas/SharedContext"}}},
        "DerivedContext": {"allOf": [{"$ref": "#/components/schemas/SharedContext"}, {"type": "object", "properties": {"label": {"type": "string"}}}]},
        "Unused": {"type": "object"}
      }}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    models = builder.models_namespace.not_nil!

    models.find_child_by_name("Person", find_in_child_elements: false).should_not be_nil
    models.find_child_by_name("Team", find_in_child_elements: false).should_not be_nil
    shared = models.find_child_by_name("SharedContext", find_in_child_elements: false).as(CodeDOM::CodeClass)
    models.find_child_by_name("DerivedContext", find_in_child_elements: false).should_not be_nil
    models.find_child_by_name("Unused", find_in_child_elements: false).should be_nil
    shared.properties.find { |property| property.name == "parent" }.not_nil!.type.not_nil!.name.should eq("SharedContext")
  end
end

describe "Operation error mappings" do
  it "uses the default error response for absent client and server ranges" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/tasks": {"get": {"responses": {
          "200": {"description": "OK"},
          "401": {"$ref": "#/components/responses/ErrorResponse"},
          "default": {"$ref": "#/components/responses/ErrorResponse"}
        }}}
      },
      "components": {
        "responses": {"ErrorResponse": {"description": "Error", "content": {"application/problem+json": {"schema": {"$ref": "#/components/schemas/Error"}}}}},
        "schemas": {"Error": {"type": "object", "properties": {"message": {"type": "string"}}}}
      }
    }))
    builder = KiotaBuilder.new("Client", "Models", ["application/json"])
    root = builder.create_source_model(builder.create_uri_space(doc))
    tasks = root.find_namespace_by_name("Client.tasks").not_nil!
    request_builder = tasks.find_child_by_name("TasksRequestBuilder", find_in_child_elements: false).as(CodeDOM::CodeClass)
    method = request_builder.methods.find { |candidate| candidate.kind == CodeDOM::CodeMethodKind::RequestExecutor }.not_nil!

    method.error_mappings.keys.sort.should eq(["401", "4XX", "5XX"])
    method.error_mappings.each_value { |type| type.not_nil!.name.should eq("Error") }
    builder.models_namespace.not_nil!.find_child_by_name("Error", find_in_child_elements: false).as(CodeDOM::CodeClass).kind.should eq(CodeDOM::CodeClassKind::ErrorModel)
  end
end

describe "Paging extensions" do
  it "copies x-ms-pageable metadata to the request executor" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/answers": {
          "get": {
            "x-ms-pageable": {"itemName": "value", "nextLinkName": "nextLink", "operationName": "listAnswersNext"},
            "responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/AnswerCollectionResponse"}}}}}
          }
        }
      },
      "components": {"schemas": {
        "AnswerCollectionResponse": {"type": "object", "properties": {"value": {"type": "array", "items": {"type": "string"}}, "nextLink": {"type": "string"}}}
      }}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    answers = root.find_namespace_by_name("Client.answers").not_nil!
    request_builder = answers.find_child_by_name("AnswersRequestBuilder", find_in_child_elements: false).as(CodeDOM::CodeClass)
    method = request_builder.methods.find { |candidate| candidate.kind == CodeDOM::CodeMethodKind::RequestExecutor }.not_nil!

    paging = method.paging_information.not_nil!
    paging.item_name.should eq("value")
    paging.next_link_name.should eq("nextLink")
    paging.operation_name.should eq("listAnswersNext")
  end
end

describe "Operation deprecation" do
  it "marks executor and request-generator methods for deprecated operations" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/legacy": {
          "post": {
            "deprecated": true,
            "responses": {"204": {"description": "No content"}}
          }
        }
      }
    }))
    builder = KiotaBuilder.new("Client", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    legacy = root.find_namespace_by_name("Client.legacy").not_nil!
    request_builder = legacy.find_child_by_name("LegacyRequestBuilder", find_in_child_elements: false).as(CodeDOM::CodeClass)

    request_builder.methods.select { |method| method.name == "Post" }.each do |method|
      method.deprecation.not_nil!.is_deprecated?.should be_true
    end
  end
end

describe "Operation documentation" do
  it "prefers an operation description over its summary" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Test", "version": "1.0.0"},
      "paths": {"/users": {"get": {
        "summary": "Short summary", "description": "Detailed description",
        "responses": {"204": {"description": "No content"}}
      }}}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    users = root.find_namespace_by_name("Client.users").not_nil!
    request_builder = users.find_child_by_name("UsersRequestBuilder", find_in_child_elements: false).as(CodeDOM::CodeClass)
    method = request_builder.methods.find { |candidate| candidate.name == "Get" }.not_nil!

    method.documentation.description_template.should eq("Detailed description")
  end

  it "carries externalDocs into request-method documentation" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Test", "version": "1.0.0"},
      "paths": {"/users": {"get": {
        "externalDocs": {"description": "API reference", "url": "https://example.com/docs/users"},
        "responses": {"204": {"description": "No content"}}
      }}}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    users = root.find_namespace_by_name("Client.users").not_nil!
    request_builder = users.find_child_by_name("UsersRequestBuilder", find_in_child_elements: false).as(CodeDOM::CodeClass)
    method = request_builder.methods.find { |candidate| candidate.name == "Get" }.not_nil!

    method.documentation.documentation_label.should eq("API reference")
    method.documentation.documentation_link.should eq("https://example.com/docs/users")
  end
end

describe "Read-only schema properties" do
  it "preserves OpenAPI readOnly on generated model properties" do
    doc = OpenAPI::OpenApiDocument.from_json(%({"openapi":"3.0.1","info":{"title":"T","version":"1"},"paths":{"/users":{"get":{"responses":{"200":{"description":"OK","content":{"application/json":{"schema":{"$ref":"#/components/schemas/User"}}}}}}}},"components":{"schemas":{"User":{"type":"object","properties":{"id":{"type":"string","readOnly":true}}}}}}))
    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    user = builder.models_namespace.not_nil!.find_child_by_name("User", find_in_child_elements: false).as(CodeDOM::CodeClass)
    user.properties.find!(&.name.==("id")).read_only?.should be_true
  end
end

describe "Write-only schema properties" do
  it "preserves OpenAPI writeOnly on generated model properties" do
    doc = OpenAPI::OpenApiDocument.from_json(%({"openapi":"3.0.1","info":{"title":"T","version":"1"},"paths":{"/users":{"get":{"responses":{"200":{"description":"OK","content":{"application/json":{"schema":{"$ref":"#/components/schemas/User"}}}}}}}},"components":{"schemas":{"User":{"type":"object","properties":{"password":{"type":"string","writeOnly":true}}}}}}))
    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    user = builder.models_namespace.not_nil!.find_child_by_name("User", find_in_child_elements: false).as(CodeDOM::CodeClass)
    user.properties.find!(&.name.==("password")).write_only?.should be_true
  end
end
