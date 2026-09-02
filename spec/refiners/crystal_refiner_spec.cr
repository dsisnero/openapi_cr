require "../spec_helper"

include OpenApiGenerator
include OpenApiGenerator::CodeDOM
include OpenApiGenerator::Refiners

describe CrystalRefiner do
  describe ".refine" do
    it "escapes Crystal reserved class names" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "class")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      CrystalRefiner.refine(root)

      klass.name.should eq("class_escaped")
    end

    it "escapes Crystal reserved property names" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "User")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      prop = CodeProperty.new(name: "end", kind: CodePropertyKind::Custom)
      klass.add_property(prop)

      CrystalRefiner.refine(root)

      prop.name.should eq("end_escaped")
    end

    it "does not rename non-reserved names" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "User")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      CrystalRefiner.refine(root)

      klass.name.should eq("User")
    end

    it "replaces Crystal reserved enum names" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      enum_def = CodeEnum.new(name: "module")
      ns.add_enum(enum_def)

      CrystalRefiner.refine(root)

      enum_def.name.should eq("module_escaped")
    end
  end

  describe "property name conversion" do
    it "converts PascalCase property names to snake_case" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "User")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      prop = CodeProperty.new(name: "photoUrls")
      prop.type = CodeType.new(name: "array")
      klass.add_property(prop)

      CrystalRefiner.refine(root)

      prop.name.should eq("photo_urls")
      prop.serialization_name.should eq("photoUrls")
    end

    it "converts camelCase property names to snake_case" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "User")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      prop = CodeProperty.new(name: "petId")
      prop.type = CodeType.new(name: "integer")
      klass.add_property(prop)

      CrystalRefiner.refine(root)

      prop.name.should eq("pet_id")
      prop.serialization_name.should eq("petId")
    end

    it "does not modify already snake_case names" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "User")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      prop = CodeProperty.new(name: "first_name")
      prop.type = CodeType.new(name: "string")
      klass.add_property(prop)

      CrystalRefiner.refine(root)

      prop.name.should eq("first_name")
      prop.serialization_name.should eq("")
    end

    it "converts multi-word camelCase to snake_case" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "User")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      prop = CodeProperty.new(name: "findByStatus")
      prop.type = CodeType.new(name: "string")
      klass.add_property(prop)

      CrystalRefiner.refine(root)

      prop.name.should eq("find_by_status")
      prop.serialization_name.should eq("findByStatus")
    end
  end

  describe "query parameter mapper" do
    it "adds mapper method to QueryParameters class with escaped properties" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "GetQueryParameters")
      klass.kind = CodeClassKind::QueryParameters
      ns.add_class(klass)

      prop = CodeProperty.new(name: "select")
      prop.kind = CodePropertyKind::QueryParameter
      prop.serialization_name = "%24select"
      prop.type = CodeType.new(name: "string")
      klass.add_property(prop)

      CrystalRefiner.refine(root)

      klass.methods.any? { |method| method.kind == CodeMethodKind::QueryParametersMapper }.should be_true
    end

    it "does not add mapper when no escaped properties" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "GetQueryParameters")
      klass.kind = CodeClassKind::QueryParameters
      ns.add_class(klass)

      prop = CodeProperty.new(name: "filter")
      prop.kind = CodePropertyKind::QueryParameter
      prop.serialization_name = ""
      prop.type = CodeType.new(name: "string")
      klass.add_property(prop)

      CrystalRefiner.refine(root)

      klass.methods.any? { |method| method.kind == CodeMethodKind::QueryParametersMapper }.should be_false
    end
  end

  describe "core type correction" do
    it "replaces DateTimeOffset with Time" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "Event")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      method = CodeMethod.new(name: "get")
      method.return_type = CodeType.new(name: "DateTimeOffset")
      klass.add_method(method)

      CrystalRefiner.refine(root)

      method.return_type.try(&.name).should eq("Time")
    end

    it "replaces DateOnly with Time" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "Event")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      method = CodeMethod.new(name: "get")
      method.return_type = CodeType.new(name: "DateOnly")
      klass.add_method(method)

      CrystalRefiner.refine(root)

      method.return_type.try(&.name).should eq("Time")
    end

    it "replaces TimeOnly with Time" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "Event")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      method = CodeMethod.new(name: "get")
      method.return_type = CodeType.new(name: "TimeOnly")
      klass.add_method(method)

      CrystalRefiner.refine(root)

      method.return_type.try(&.name).should eq("Time")
    end

    it "replaces ISODuration with Time::Span" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "Event")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      method = CodeMethod.new(name: "get")
      method.return_type = CodeType.new(name: "ISODuration")
      klass.add_method(method)

      CrystalRefiner.refine(root)

      method.return_type.try(&.name).should eq("Time::Span")
    end

    it "replaces binary with Bytes" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "File")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      prop = CodeProperty.new(name: "content")
      prop.type = CodeType.new(name: "binary")
      prop.kind = CodePropertyKind::Custom
      klass.add_property(prop)

      CrystalRefiner.refine(root)

      prop.type.try(&.name).should eq("Bytes")
    end

    it "corrects method parameter types" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "Service")
      klass.kind = CodeClassKind::RequestBuilder
      ns.add_class(klass)

      method = CodeMethod.new(name: "create")
      param = CodeParameter.new(name: "body")
      param.type = CodeType.new(name: "DateTimeOffset")
      method.add_parameter(param)
      klass.add_method(method)

      CrystalRefiner.refine(root)

      method.parameters.first.type.as(CodeDOM::CodeType).name.should eq("Time")
    end
  end

  describe "error class parent" do
    it "sets ApiError as parent for error model classes" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "MyError")
      klass.kind = CodeClassKind::ErrorModel
      ns.add_class(klass)

      CrystalRefiner.refine(root)

      klass.parent_class_name.should eq("ApiError")
    end

    it "does not set parent for non-error classes" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "User")
      klass.kind = CodeClassKind::Model
      ns.add_class(klass)

      CrystalRefiner.refine(root)

      klass.parent_class_name.should be_empty
    end

    it "renames an error model message property without changing its wire name" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")
      klass = CodeClass.new(name: "ValidationError")
      klass.kind = CodeClassKind::ErrorModel
      message = CodeProperty.new(name: "message")
      klass.add_property(message)
      ns.add_class(klass)

      CrystalRefiner.refine(root)

      message.name.should eq("error_message")
      message.serialization_name.should eq("message")
    end
  end

  describe "error mappings deduplication" do
    it "merges identical 4XX and 5XX mappings into XXX" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "Client")
      klass.kind = CodeClassKind::RequestBuilder
      ns.add_class(klass)

      err_type = CodeType.new(name: "ApiError")

      method = CodeMethod.new(name: "get", kind: CodeMethodKind::RequestExecutor)
      method.error_mappings["4XX"] = err_type
      method.error_mappings["5XX"] = err_type
      klass.add_method(method)

      CrystalRefiner.refine(root)

      method.error_mappings.has_key?("4XX").should be_false
      method.error_mappings.has_key?("5XX").should be_false
      method.error_mappings["XXX"].should eq(err_type)
    end

    it "keeps distinct 4XX and 5XX mappings separate" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "Client")
      klass.kind = CodeClassKind::RequestBuilder
      ns.add_class(klass)

      err4 = CodeType.new(name: "ClientError")
      err5 = CodeType.new(name: "ServerError")

      method = CodeMethod.new(name: "get", kind: CodeMethodKind::RequestExecutor)
      method.error_mappings["4XX"] = err4
      method.error_mappings["5XX"] = err5
      klass.add_method(method)

      CrystalRefiner.refine(root)

      method.error_mappings.has_key?("4XX").should be_true
      method.error_mappings.has_key?("5XX").should be_true
      method.error_mappings.has_key?("XXX").should be_false
    end
  end

  describe "request builder base class" do
    it "creates BaseRequestBuilder with common properties" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "UsersRequestBuilder")
      klass.kind = CodeClassKind::RequestBuilder
      ns.add_class(klass)

      pt = CodeProperty.new(name: "path_parameters", kind: CodePropertyKind::PathParameters)
      klass.add_property(pt)
      rd = CodeProperty.new(name: "request_adapter", kind: CodePropertyKind::RequestAdapter)
      klass.add_property(rd)
      ut = CodeProperty.new(name: "url_template", kind: CodePropertyKind::UrlTemplate)
      klass.add_property(ut)

      CrystalRefiner.refine(root)

      klass.parent_class_name.should eq("BaseRequestBuilder")
    end

    it "BaseRequestBuilder contains infra properties" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      klass = CodeClass.new(name: "UsersRequestBuilder")
      klass.kind = CodeClassKind::RequestBuilder
      ns.add_class(klass)

      klass.add_property(CodeProperty.new(name: "path_parameters", kind: CodePropertyKind::PathParameters))
      klass.add_property(CodeProperty.new(name: "request_adapter", kind: CodePropertyKind::RequestAdapter))
      klass.add_property(CodeProperty.new(name: "url_template", kind: CodePropertyKind::UrlTemplate))

      CrystalRefiner.refine(root)

      base_classes = root.classes.select { |base_klass| base_klass.name == "BaseRequestBuilder" }
      base_classes.size.should eq(1)
      base = base_classes.first
      base.properties.map(&.kind).should contain(CodePropertyKind::PathParameters)
      base.properties.map(&.kind).should contain(CodePropertyKind::RequestAdapter)
      base.properties.size.should eq(2)
    end
  end

  describe "backing store" do
    it "adds BackedModel implements and BackingStore property to model classes" do
      CrystalRefiner.uses_backing_store = true

      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")
      user_klass = CodeClass.new(name: "User")
      user_klass.kind = CodeClassKind::Model
      ns.add_class(user_klass)

      CrystalRefiner.refine(root)

      backed_store_prop = user_klass.get_property_of_kind(CodePropertyKind::BackingStore)
      backed_store_prop.should_not be_nil
      backed_store_prop.not_nil!.name.should eq("backing_store")

      impl = user_klass.start_block.find_implement_by_name("BackedModel")
      impl.should_not be_nil
    ensure
      CrystalRefiner.uses_backing_store = false
    end

    it "does not add backing store to request builder classes" do
      CrystalRefiner.uses_backing_store = true

      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")
      req_klass = CodeClass.new(name: "UsersRequestBuilder")
      req_klass.kind = CodeClassKind::RequestBuilder
      ns.add_class(req_klass)

      CrystalRefiner.refine(root)

      backed_store_prop = req_klass.get_property_of_kind(CodePropertyKind::BackingStore)
      backed_store_prop.should be_nil
    ensure
      CrystalRefiner.uses_backing_store = false
    end

    it "skips backing store when uses_backing_store is false" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")
      user_klass = CodeClass.new(name: "User")
      user_klass.kind = CodeClassKind::Model
      ns.add_class(user_klass)

      CrystalRefiner.refine(root)

      backed_store_prop = user_klass.get_property_of_kind(CodePropertyKind::BackingStore)
      backed_store_prop.should be_nil
    end
  end

  describe "updates references to escaped classes" do
    it "updates parent class name when base class is renamed" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      base = CodeClass.new(name: "case")
      base.kind = CodeClassKind::Model
      ns.add_class(base)

      child = CodeClass.new(name: "EdiscoveryCase")
      child.kind = CodeClassKind::Model
      child.parent_class_name = "case"
      ns.add_class(child)

      CrystalRefiner.refine(root)

      base.name.should eq("case_escaped")
      child.parent_class_name.should eq("case_escaped")
    end

    it "updates property type when referenced class is renamed" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      target = CodeClass.new(name: "module")
      target.kind = CodeClassKind::Model
      ns.add_class(target)

      holder = CodeClass.new(name: "Container")
      holder.kind = CodeClassKind::Model
      ns.add_class(holder)

      prop = CodeProperty.new(name: "mod")
      prop.type = CodeType.new(name: "module")
      holder.add_property(prop)

      CrystalRefiner.refine(root)

      target.name.should eq("module_escaped")
      prop.type.try(&.name).should eq("module_escaped")
    end

    it "updates method return type when referenced class is renamed" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      target = CodeClass.new(name: "while")
      target.kind = CodeClassKind::Model
      ns.add_class(target)

      holder = CodeClass.new(name: "Service")
      holder.kind = CodeClassKind::RequestBuilder
      ns.add_class(holder)

      meth = CodeMethod.new(name: "get", kind: CodeMethodKind::RequestExecutor)
      meth.return_type = CodeType.new(name: "while")
      holder.add_method(meth)

      CrystalRefiner.refine(root)

      target.name.should eq("while_escaped")
      meth.return_type.try(&.name).should eq("while_escaped")
    end

    it "updates indexer return type when referenced class is renamed" do
      root = CodeNamespace.init_root_namespace
      ns = root.add_namespace("test")

      target = CodeClass.new(name: "begin")
      target.kind = CodeClassKind::Model
      ns.add_class(target)

      holder = CodeClass.new(name: "Collection")
      holder.kind = CodeClassKind::RequestBuilder
      ns.add_class(holder)

      indexer = CodeIndexer.new(name: "test-indexer")
      indexer.return_type = CodeType.new(name: "begin")
      holder.add_child_element(indexer)

      CrystalRefiner.refine(root)

      target.name.should eq("begin_escaped")
      indexer.return_type.try(&.name).should eq("begin_escaped")
    end
  end
end
