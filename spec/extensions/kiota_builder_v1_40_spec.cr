require "../spec_helper"

include OpenApiGenerator

describe "Kiota v1.40 builder conformance" do
  it "normalizes compatible primitive defaults and omits invalid ones" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Defaults", "version": "1.0.0"},
      "paths": {
        "/api": {"get": {"responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/Sample"}}}}}}}
      },
      "components": {
        "schemas": {
          "Sample": {
            "type": "object",
            "properties": {
              "actual_boolean": {"type": "boolean", "default": false},
              "string_boolean": {"type": "boolean", "default": "true"},
              "hostile_boolean": {"type": "boolean", "default": "not-a-bool"},
              "string_number": {"type": "number", "format": "double", "default": "1.5"},
              "hostile_number": {"type": "number", "format": "double", "default": "1; exit"},
              "fractional_integer": {"type": "integer", "format": "int32", "default": "1.5"},
              "overflowing_byte": {"type": "integer", "format": "uint8", "default": "256"},
              "numeric_default": {"type": "integer", "format": "int32", "default": 15},
              "string_default": {"type": "string", "default": "hello"},
              "null_default": {"type": "string", "default": "null"}
            }
          }
        }
      }
    }))
    builder = KiotaBuilder.new("Client", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    sample = builder.models_namespace.not_nil!.find_child_by_name("Sample", find_in_child_elements: false).as(CodeDOM::CodeClass)

    defaults = sample.properties.to_h { |prop| {prop.name, prop.default_value} }
    defaults["actual_boolean"].should eq("false")
    defaults["string_boolean"].should eq("true")
    defaults["hostile_boolean"].should eq("")
    defaults["string_number"].should eq("1.5")
    defaults["hostile_number"].should eq("")
    defaults["fractional_integer"].should eq("")
    defaults["overflowing_byte"].should eq("")
    defaults["numeric_default"].should eq("15")
    defaults["string_default"].should eq(%("hello"))
    defaults["null_default"].should eq("")
  end

  it "generates Nil return types for HEAD requests without a response schema" do
    [[200], [200, 304, 400]].each do |codes|
      responses = codes.map { |code| %("#{code}": {"description": "ok"}) }.join(", ")
      doc = OpenAPI::OpenApiDocument.from_json(%({
        "openapi": "3.0.1",
        "info": {"title": "Head", "version": "1.0.0"},
        "paths": {"/answer": {"head": {"responses": {#{responses}}}}}
      }))
      builder = KiotaBuilder.new("TestClient", "Models")
      root = builder.create_source_model(builder.create_uri_space(doc))
      ns = root.find_namespace_by_name("TestClient.answer").not_nil!
      request_builder = ns.find_child_by_name("AnswerRequestBuilder", find_in_child_elements: false).as(CodeDOM::CodeClass)
      executor = request_builder.methods.find { |method| method.kind == CodeDOM::CodeMethodKind::RequestExecutor }.not_nil!
      executor.return_type.try(&.name).should eq("Nil")
    end
  end

  it "propagates x-ms-deprecation on a child path to its navigation property" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Deprecation", "version": "1.0.0"},
      "paths": {
        "/api/current": {"get": {"responses": {"200": {"description": "ok"}}}},
        "/api/legacy": {
          "get": {
            "deprecated": true,
            "x-ms-deprecation": {"description": "Use current instead", "version": "2.0"},
            "responses": {"200": {"description": "ok"}}
          }
        }
      }
    }))
    builder = KiotaBuilder.new("Graph", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    api_ns = root.find_namespace_by_name("Graph.api").not_nil!
    api_builder = api_ns.find_child_by_name("ApiRequestBuilder", find_in_child_elements: false).as(CodeDOM::CodeClass)

    legacy = api_builder.properties.find!(&.name.==("legacy"))
    legacy.deprecation.should_not be_nil
    legacy_deprecation = legacy.deprecation.not_nil!
    legacy_deprecation.is_deprecated?.should be_true
    legacy_deprecation.description.should eq("Use current instead")
    legacy_deprecation.version.should eq("2.0")

    current = api_builder.properties.find!(&.name.==("current"))
    current.deprecation.should be_nil

    root_ns = root.find_namespace_by_name("Graph").not_nil!
    root_builder = root_ns.find_child_by_name("Graph", find_in_child_elements: false).as(CodeDOM::CodeClass)
    api_property = root_builder.properties.find!(&.name.==("api"))
    api_property.deprecation.should be_nil
  end

  it "unwraps singleton allOf query parameter schemas before mapping enums" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Query", "version": "1.0.0"},
      "paths": {"/reports": {"get": {
        "parameters": [
          {"name": "status", "in": "query", "schema": {"allOf": [{"type": "string", "enum": ["open", "closed"]}]}}
        ],
        "responses": {"204": {"description": "No content"}}
      }}}
    }))
    builder = KiotaBuilder.new("Client", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    reports_ns = root.find_namespace_by_name("Client.reports").not_nil!
    reports = reports_ns.find_child_by_name("ReportsRequestBuilder", find_in_child_elements: false).as(CodeDOM::CodeClass)
    query_parameters = reports.inner_classes.find! { |klass| klass.kind == CodeDOM::CodeClassKind::QueryParameters }
    status = query_parameters.properties.find!(&.name.==("status"))
    status.type.try(&.name).should eq("GetStatusQueryParameterType")
    status.type.as(CodeDOM::CodeType).type_definition.as(CodeDOM::CodeEnum).options.map(&.serialization_name).should eq(["open", "closed"])
  end

  it "squishes nullable oneOf reference properties in either branch order" do
    [true, false].each do |reference_first|
      branches = if reference_first
                   %({"$ref": "#/components/schemas/child"}, {"type": "null"})
                 else
                   %({"type": "null"}, {"$ref": "#/components/schemas/child"})
                 end
      doc = OpenAPI::OpenApiDocument.from_json(%({
        "openapi": "3.0.1",
        "info": {"title": "Nullable", "version": "1.0.0"},
        "paths": {"/thing": {"get": {"responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/parent"}}}}}}}},
        "components": {
          "schemas": {
            "child": {"type": "object", "properties": {"id": {"type": "string"}}},
            "parent": {"type": "object", "properties": {"child": {"oneOf": [#{branches}]}}}
          }
        }
      }))
      builder = KiotaBuilder.new("Graph", "Models")
      builder.create_source_model(builder.create_uri_space(doc))
      models = builder.models_namespace.not_nil!
      parent = models.find_child_by_name("Parent", find_in_child_elements: false).as(CodeDOM::CodeClass)
      child_prop = parent.properties.find!(&.name.==("child"))
      child_prop.type.as(CodeDOM::CodeType).name.should eq("Child")
      models.find_child_by_name("ParentChild", find_in_child_elements: false).should be_nil
    end
  end

  it "squishes lonely nullable oneOf response wrappers" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Nullable", "version": "1.0.0"},
      "paths": {"/createUploadSession": {"get": {"responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {
        "oneOf": [{"$ref": "#/components/schemas/uploadSession"}, {"type": "null"}]
      }}}}}}}},
      "components": {"schemas": {"uploadSession": {"type": "object", "properties": {"id": {"type": "string"}}}}}
    }))
    builder = KiotaBuilder.new("Graph", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    models = builder.models_namespace.not_nil!
    models.find_child_by_name("UploadSession", find_in_child_elements: false).should_not be_nil
    ns = root.find_namespace_by_name("Graph.createUploadSession").not_nil!
    rb = ns.find_child_by_name("CreateUploadSessionRequestBuilder", find_in_child_elements: false).as(CodeDOM::CodeClass)
    executor = rb.methods.find! { |method| method.kind == CodeDOM::CodeMethodKind::RequestExecutor }
    executor.return_type.should be_a(CodeDOM::CodeType)
    models.find_child_by_name("createUploadSessionResponseMember1", find_in_child_elements: false).should be_nil
  end

  it "preserves multi-member oneOf unions that include null" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Union", "version": "1.0.0"},
      "paths": {"/thing": {"get": {"responses": {"200": {"description": "OK", "content": {"application/json": {"schema": {"$ref": "#/components/schemas/oneOfNullable"}}}}}}}},
      "components": {"schemas": {"oneOfNullable": {"type": "object", "properties": {"date": {"oneOf": [{"type": "string"}, {"type": "number", "format": "int64"}, {"type": "null"}]}}}}}
    }))
    builder = KiotaBuilder.new("Graph", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    models = builder.models_namespace.not_nil!
    model = models.find_child_by_name("OneOfNullable", find_in_child_elements: false).as(CodeDOM::CodeClass)
    date_prop = model.properties.find!(&.name.==("date"))
    union = date_prop.type.as(CodeDOM::CodeComposedTypeBase)
    union.types.map(&.name).should contain("string")
    union.types.map(&.name).should contain("int64")
  end

  it "generates models referenced by webhook schemas" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.1.0",
      "info": {"title": "Webhook API", "version": "1.0.0"},
      "paths": {},
      "webhooks": {
        "orderCreated": {
          "post": {
            "requestBody": {
              "required": true,
              "content": {"application/json": {"schema": {"$ref": "#/components/schemas/OrderCreated"}}}
            },
            "responses": {
              "200": {
                "description": "Accepted",
                "content": {"application/json": {"schema": {"$ref": "#/components/schemas/WebhookAcknowledgement"}}}
              }
            }
          }
        }
      },
      "components": {
        "schemas": {
          "OrderCreated": {"type": "object", "required": ["orderId"], "properties": {"orderId": {"type": "string"}}},
          "WebhookAcknowledgement": {"type": "object", "properties": {"accepted": {"type": "boolean"}}}
        }
      }
    }))
    doc.webhooks.not_nil!.has_key?("orderCreated").should be_true
    builder = KiotaBuilder.new("Webhook", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    models = builder.models_namespace.not_nil!
    order = models.find_child_by_name("OrderCreated", find_in_child_elements: false).as(CodeDOM::CodeClass)
    order.properties.map(&.name).should contain("orderId")
    ack = models.find_child_by_name("WebhookAcknowledgement", find_in_child_elements: false).as(CodeDOM::CodeClass)
    ack.properties.map(&.name).should contain("accepted")
  end

  it "generates models for inline webhook schemas" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.1.0",
      "info": {"title": "Webhook API", "version": "1.0.0"},
      "paths": {},
      "webhooks": {
        "deliveryFailed": {
          "post": {
            "requestBody": {
              "content": {"application/json": {"schema": {"type": "object", "properties": {"reason": {"type": "string"}}}}}
            },
            "responses": {
              "200": {
                "description": "Accepted",
                "content": {"application/json": {"schema": {"type": "object", "properties": {"accepted": {"type": "boolean"}}}}}
              }
            }
          }
        }
      }
    }))
    builder = KiotaBuilder.new("Webhook", "Models")
    builder.create_source_model(builder.create_uri_space(doc))
    models = builder.models_namespace.not_nil!
    request_model = models.find_child_by_name("DeliveryFailedPostRequestBody", find_in_child_elements: false).as(CodeDOM::CodeClass)
    request_model.properties.map(&.name).should contain("reason")
    response_model = models.find_child_by_name("DeliveryFailedPost200Response", find_in_child_elements: false).as(CodeDOM::CodeClass)
    response_model.properties.map(&.name).should contain("accepted")
  end

  it "uses MultipartBody for multipart form requests with encoding" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Example", "description": "Example", "version": "1.0.1"},
      "servers": [{"url": "https://example.org"}],
      "paths": {
        "/directoryObject": {
          "post": {
            "requestBody": {
              "content": {
                "text/csv": {
                  "schema": {
                    "type": "object",
                    "properties": {"file": {"type": "string", "format": "binary"}}
                  },
                  "encoding": {"file": {"style": "form"}}
                },
                "multipart/form-data": {
                  "schema": {
                    "type": "object",
                    "properties": {
                      "id": {"type": "string", "format": "uuid"},
                      "address": {"$ref": "#/components/schemas/address"},
                      "profileImage": {"type": "string", "format": "binary"}
                    }
                  },
                  "encoding": {
                    "id": {"contentType": "text/plain"},
                    "address": {"contentType": "application/json"},
                    "profileImage": {"contentType": "image/png"}
                  }
                }
              }
            },
            "responses": {
              "204": {"description": "No content", "content": {"application/json": {"schema": {"type": "string"}}}}
            }
          }
        }
      },
      "components": {
        "schemas": {
          "address": {
            "type": "object",
            "properties": {"street": {"type": "string"}, "city": {"type": "string"}}
          }
        }
      }
    }))
    builder = KiotaBuilder.new("Graph", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    rb_class = root.find_child_by_name("DirectoryObjectRequestBuilder", find_in_child_elements: true).as(CodeDOM::CodeClass)
    post_method = rb_class.find_child_by_name("Post", find_in_child_elements: false).as(CodeDOM::CodeMethod)
    body_parameter = post_method.parameters.find { |param| param.kind == CodeDOM::CodeParameterKind::RequestBody }.not_nil!
    body_parameter.type.try(&.name).should eq("MultipartBody")
    models = builder.models_namespace.not_nil!
    models.find_child_by_name("Address", find_in_child_elements: false).should_not be_nil
  end

  it "uses MultipartBody for single-content multipart requests without encoding" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Example", "version": "1.0.1"},
      "servers": [{"url": "https://example.org"}],
      "paths": {
        "/directoryObject": {
          "post": {
            "requestBody": {
              "content": {
                "multipart/form-data": {
                  "schema": {
                    "type": "object",
                    "properties": {
                      "id": {"type": "string", "format": "uuid"},
                      "address": {"$ref": "#/components/schemas/address"},
                      "profileImage": {"type": "string", "format": "binary"}
                    }
                  }
                }
              }
            },
            "responses": {
              "204": {"description": "No content", "content": {"application/json": {"schema": {"type": "string"}}}}
            }
          }
        }
      },
      "components": {
        "schemas": {
          "address": {
            "type": "object",
            "properties": {"street": {"type": "string"}, "city": {"type": "string"}}
          }
        }
      }
    }))
    builder = KiotaBuilder.new("Graph", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    rb_class = root.find_child_by_name("DirectoryObjectRequestBuilder", find_in_child_elements: true).as(CodeDOM::CodeClass)
    post_method = rb_class.find_child_by_name("Post", find_in_child_elements: false).as(CodeDOM::CodeMethod)
    body_parameter = post_method.parameters.find { |param| param.kind == CodeDOM::CodeParameterKind::RequestBody }.not_nil!
    body_parameter.type.try(&.name).should eq("MultipartBody")
    builder.models_namespace.not_nil!.find_child_by_name("Address", find_in_child_elements: false).should_not be_nil
  end

  it "does not materialize JSON multipart models when JSON is not a structured mime type" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Example", "version": "1.0.1"},
      "servers": [{"url": "https://example.org"}],
      "paths": {
        "/directoryObject": {
          "post": {
            "requestBody": {
              "content": {
                "multipart/form-data": {
                  "schema": {
                    "type": "object",
                    "properties": {
                      "id": {"type": "string", "format": "uuid"},
                      "address": {"$ref": "#/components/schemas/address"},
                      "profileImage": {"type": "string", "format": "binary"}
                    }
                  }
                }
              }
            },
            "responses": {
              "204": {"description": "No content", "content": {"application/json": {"schema": {"type": "string"}}}}
            }
          }
        }
      },
      "components": {
        "schemas": {
          "address": {
            "type": "object",
            "properties": {"street": {"type": "string"}, "city": {"type": "string"}}
          }
        }
      }
    }))
    builder = KiotaBuilder.new("Graph", "Models", ["multipart/form-data;q=1"])
    root = builder.create_source_model(builder.create_uri_space(doc))
    rb_class = root.find_child_by_name("DirectoryObjectRequestBuilder", find_in_child_elements: true).as(CodeDOM::CodeClass)
    post_method = rb_class.find_child_by_name("Post", find_in_child_elements: false).as(CodeDOM::CodeMethod)
    body_parameter = post_method.parameters.find { |param| param.kind == CodeDOM::CodeParameterKind::RequestBody }.not_nil!
    body_parameter.type.try(&.name).should eq("MultipartBody")
    builder.models_namespace.not_nil!.find_child_by_name("Address", find_in_child_elements: false).should be_nil
  end

  it "creates a request body model when multiple content types include multipart without multipart priority" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Example", "version": "1.0.1"},
      "servers": [{"url": "https://example.org"}],
      "paths": {
        "/directoryObject": {
          "post": {
            "requestBody": {
              "content": {
                "multipart/form-data": {
                  "schema": {
                    "type": "object",
                    "properties": {
                      "id": {"type": "string", "format": "uuid"},
                      "address": {"$ref": "#/components/schemas/address"},
                      "profileImage": {"type": "string", "format": "binary"}
                    }
                  }
                },
                "application/json": {
                  "schema": {
                    "type": "object",
                    "properties": {
                      "id": {"type": "string", "format": "uuid"},
                      "address": {"$ref": "#/components/schemas/address"},
                      "profileImage": {"type": "string", "format": "binary"}
                    }
                  }
                }
              }
            },
            "responses": {
              "204": {"description": "No content", "content": {"application/json": {"schema": {"type": "string"}}}}
            }
          }
        }
      },
      "components": {
        "schemas": {
          "address": {
            "type": "object",
            "properties": {"street": {"type": "string"}, "city": {"type": "string"}}
          }
        }
      }
    }))
    builder = KiotaBuilder.new("Graph", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    rb_class = root.find_child_by_name("DirectoryObjectRequestBuilder", find_in_child_elements: true).as(CodeDOM::CodeClass)
    post_method = rb_class.find_child_by_name("Post", find_in_child_elements: false).as(CodeDOM::CodeMethod)
    body_parameter = post_method.parameters.find { |param| param.kind == CodeDOM::CodeParameterKind::RequestBody }.not_nil!
    body_parameter.type.try(&.name).try(&.downcase).should eq("directoryobjectpostrequestbody")
    builder.models_namespace.not_nil!.find_child_by_name("Address", find_in_child_elements: false).should_not be_nil
  end

  it "creates a request body model when multiple content types include multipart priority forms without encoding" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Example", "version": "1.0.1"},
      "servers": [{"url": "https://example.org"}],
      "paths": {
        "/directoryObject": {
          "post": {
            "requestBody": {
              "content": {
                "multipart/form-data": {
                  "schema": {
                    "type": "object",
                    "properties": {
                      "id": {"type": "string", "format": "uuid"},
                      "address": {"$ref": "#/components/schemas/address"},
                      "profileImage": {"type": "string", "format": "binary"}
                    }
                  }
                },
                "application/json": {
                  "schema": {
                    "type": "object",
                    "properties": {
                      "id": {"type": "string", "format": "uuid"},
                      "address": {"$ref": "#/components/schemas/address"},
                      "profileImage": {"type": "string", "format": "binary"}
                    }
                  }
                }
              }
            },
            "responses": {
              "204": {"description": "No content", "content": {"application/json": {"schema": {"type": "string"}}}}
            }
          }
        }
      },
      "components": {
        "schemas": {
          "address": {
            "type": "object",
            "properties": {"street": {"type": "string"}, "city": {"type": "string"}}
          }
        }
      }
    }))
    builder = KiotaBuilder.new("Graph", "Models", ["application/json;q=0.1", "multipart/form-data;q=1"])
    root = builder.create_source_model(builder.create_uri_space(doc))
    rb_class = root.find_child_by_name("DirectoryObjectRequestBuilder", find_in_child_elements: true).as(CodeDOM::CodeClass)
    post_method = rb_class.find_child_by_name("Post", find_in_child_elements: false).as(CodeDOM::CodeMethod)
    body_parameter = post_method.parameters.find { |param| param.kind == CodeDOM::CodeParameterKind::RequestBody }.not_nil!
    body_parameter.type.try(&.name).try(&.downcase).should eq("directoryobjectpostrequestbody")
    builder.models_namespace.not_nil!.find_child_by_name("Address", find_in_child_elements: false).should_not be_nil
  end

  it "uses MultipartBody when multiple content types include multipart priority forms with encoding" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1",
      "info": {"title": "Example", "version": "1.0.1"},
      "servers": [{"url": "https://example.org"}],
      "paths": {
        "/directoryObject": {
          "post": {
            "requestBody": {
              "content": {
                "multipart/form-data": {
                  "schema": {
                    "type": "object",
                    "properties": {
                      "id": {"type": "string", "format": "uuid"},
                      "address": {"$ref": "#/components/schemas/address"},
                      "profileImage": {"type": "string", "format": "binary"}
                    }
                  },
                  "encoding": {
                    "id": {"contentType": "text/plain"},
                    "address": {"contentType": "application/json"},
                    "profileImage": {"contentType": "image/png"}
                  }
                },
                "application/json": {
                  "schema": {
                    "type": "object",
                    "properties": {
                      "id": {"type": "string", "format": "uuid"},
                      "address": {"$ref": "#/components/schemas/address"},
                      "profileImage": {"type": "string", "format": "binary"}
                    }
                  }
                }
              }
            },
            "responses": {
              "204": {"description": "No content", "content": {"application/json": {"schema": {"type": "string"}}}}
            }
          }
        }
      },
      "components": {
        "schemas": {
          "address": {
            "type": "object",
            "properties": {"street": {"type": "string"}, "city": {"type": "string"}}
          }
        }
      }
    }))
    builder = KiotaBuilder.new("Graph", "Models", ["application/json;q=0.1", "multipart/form-data;q=1"])
    root = builder.create_source_model(builder.create_uri_space(doc))
    rb_class = root.find_child_by_name("DirectoryObjectRequestBuilder", find_in_child_elements: true).as(CodeDOM::CodeClass)
    post_method = rb_class.find_child_by_name("Post", find_in_child_elements: false).as(CodeDOM::CodeMethod)
    body_parameter = post_method.parameters.find { |param| param.kind == CodeDOM::CodeParameterKind::RequestBody }.not_nil!
    body_parameter.type.try(&.name).should eq("MultipartBody")
    builder.models_namespace.not_nil!.find_child_by_name("Address", find_in_child_elements: false).should_not be_nil
  end

  it "preserves multipart models with partial encoding" do
    {
      "{}"                                               => true,
      %({"template":{"contentType":"text/html"}})        => true,
      %({"info":{}})                                     => true,
      %({"info":{"contentType":"application/json"}})     => true,
      %({"info":{"contentType":"application/x-custom"}}) => false,
    }.each do |encoding, expected_model|
      doc = OpenAPI::OpenApiDocument.from_json(%({
        "openapi": "3.0.3",
        "info": {"title": "Multipart encoding", "version": "1.0"},
        "paths": {
          "/users": {
            "post": {
              "requestBody": {
                "content": {
                  "multipart/form-data": {
                    "schema": {
                      "type": "object",
                      "properties": {
                        "info": {"$ref": "#/components/schemas/UserInfo"},
                        "template": {"type": "string", "format": "binary"}
                      }
                    },
                    "encoding": #{encoding}
                  }
                }
              },
              "responses": {"201": {"description": "Created"}}
            }
          }
        },
        "components": {
          "schemas": {
            "UserInfo": {"type": "object", "properties": {"firstName": {"type": "string"}}}
          }
        }
      }))
      builder = KiotaBuilder.new("Graph", "Models")
      root = builder.create_source_model(builder.create_uri_space(doc))
      rb_class = root.find_child_by_name("UsersRequestBuilder", find_in_child_elements: true).as(CodeDOM::CodeClass)
      post_method = rb_class.find_child_by_name("Post", find_in_child_elements: false).as(CodeDOM::CodeMethod)
      body_parameter = post_method.parameters.find { |param| param.kind == CodeDOM::CodeParameterKind::RequestBody }.not_nil!
      body_parameter.type.try(&.name).should eq("MultipartBody")
      info = builder.models_namespace.not_nil!.find_child_by_name("UserInfo", find_in_child_elements: false).as?(CodeDOM::CodeClass)
      if expected_model
        info.should_not be_nil
        info.not_nil!.properties.map(&.name).should contain("firstName")
      else
        info.should be_nil
      end
    end
  end
end
