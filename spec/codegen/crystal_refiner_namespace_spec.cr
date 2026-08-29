require "../spec_helper"
require "../../src/openapi_generator/refiners/crystal_refiner"

include OpenApiGenerator
include OpenApiGenerator::Refiners

describe CrystalRefiner do
  describe "#add_namespace_imports" do
    it "sets module_wrappers on classes based on namespace depth" do
      root = CodeDOM::CodeNamespace.init_root_namespace
      client_ns = root.add_namespace("ApiClient")
      me_ns = client_ns.add_namespace("ApiClient.me")

      client_class = CodeDOM::CodeClass.new(name: "ApiClient")
      client_class.kind = CodeDOM::CodeClassKind::RequestBuilder
      client_ns.add_class(client_class)

      klass = CodeDOM::CodeClass.new(name: "UserRequestBuilder")
      klass.kind = CodeDOM::CodeClassKind::RequestBuilder
      me_ns.add_class(klass)

      CrystalRefiner.refine(root)

      klass.module_wrappers.should eq(["Me"])
    end

    it "sets nested module_wrappers for deep namespaces" do
      root = CodeDOM::CodeNamespace.init_root_namespace
      client_ns = root.add_namespace("ApiClient")

      client_class = CodeDOM::CodeClass.new(name: "ApiClient")
      client_class.kind = CodeDOM::CodeClassKind::RequestBuilder
      client_ns.add_class(client_class)

      deep_ns = client_ns.add_namespace("ApiClient.users.item.transitive_member_of")

      klass = CodeDOM::CodeClass.new(name: "UserRequestBuilder")
      klass.kind = CodeDOM::CodeClassKind::RequestBuilder
      deep_ns.add_class(klass)

      CrystalRefiner.refine(root)

      klass.module_wrappers.should eq(["Users", "Item", "TransitiveMemberOf"])
    end

    it "does not set module_wrappers on root client class" do
      root = CodeDOM::CodeNamespace.init_root_namespace
      client_ns = root.add_namespace("ApiClient")

      klass = CodeDOM::CodeClass.new(name: "ApiClient")
      klass.kind = CodeDOM::CodeClassKind::RequestBuilder
      client_ns.add_class(klass)

      CrystalRefiner.refine(root)

      klass.module_wrappers.should be_empty
    end

    it "sets module_wrappers on model classes in Models namespace" do
      root = CodeDOM::CodeNamespace.init_root_namespace
      client_ns = root.add_namespace("ApiClient")

      client_class = CodeDOM::CodeClass.new(name: "ApiClient")
      client_class.kind = CodeDOM::CodeClassKind::RequestBuilder
      client_ns.add_class(client_class)

      models_ns = root.add_namespace("Models")

      klass = CodeDOM::CodeClass.new(name: "User")
      klass.kind = CodeDOM::CodeClassKind::Model
      models_ns.add_class(klass)

      CrystalRefiner.refine(root)

      klass.module_wrappers.should eq(["Models"])
    end

    it "sets namespace_name on model CodeTypes referenced from request builders" do
      root = CodeDOM::CodeNamespace.init_root_namespace
      client_ns = root.add_namespace("ApiClient")

      client_class = CodeDOM::CodeClass.new(name: "ApiClient")
      client_class.kind = CodeDOM::CodeClassKind::RequestBuilder
      client_ns.add_class(client_class)

      models_ns = root.add_namespace("Models")

      user_model = CodeDOM::CodeClass.new(name: "User")
      user_model.kind = CodeDOM::CodeClassKind::Model
      models_ns.add_class(user_model)

      me_ns = client_ns.add_namespace("ApiClient.me")
      rb = CodeDOM::CodeClass.new(name: "UserRequestBuilder")
      rb.kind = CodeDOM::CodeClassKind::RequestBuilder
      client_ns.add_namespace("ApiClient.me").add_class(rb)

      meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
      return_type = CodeDOM::CodeType.new(name: "User")
      return_type.type_definition = user_model
      meth.return_type = return_type
      rb.add_method(meth)

      CrystalRefiner.refine(root)

      meth.return_type.as(CodeDOM::CodeType).namespace_name.should eq("Models")
    end

    it "sets namespace_name on request builder CodeTypes referenced as properties" do
      root = CodeDOM::CodeNamespace.init_root_namespace
      client_ns = root.add_namespace("ApiClient")

      client_class = CodeDOM::CodeClass.new(name: "ApiClient")
      client_class.kind = CodeDOM::CodeClassKind::RequestBuilder
      client_ns.add_class(client_class)

      me_ns = client_ns.add_namespace("ApiClient.me")

      target = CodeDOM::CodeClass.new(name: "UserRequestBuilder")
      target.kind = CodeDOM::CodeClassKind::RequestBuilder
      me_ns.add_class(target)

      prop = CodeDOM::CodeProperty.new(name: "user")
      prop.kind = CodeDOM::CodePropertyKind::RequestBuilder
      prop.type = CodeDOM::CodeType.new(name: "UserRequestBuilder")
      client_class.add_property(prop)

      CrystalRefiner.refine(root)

      prop.type.as(CodeDOM::CodeType).namespace_name.should eq("ApiClient.me")
    end
  end
end
