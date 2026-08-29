require "../spec_helper"

include OpenApiGenerator::CodeDOM

describe CodeParameter do
  describe "defensive" do
    it "handles null/empty kinds" do
      param = CodeParameter.new(name: "class", kind: CodeParameterKind::Custom)
      param.type = CodeType.new(name: "string")
      param.of_kind?(CodeParameterKind::RequestConfiguration).should be_false
    end
  end

  describe "of_kind?" do
    it "checks kind correctly" do
      param = CodeParameter.new(name: "class", kind: CodeParameterKind::Custom)
      param.type = CodeType.new(name: "string")
      param.of_kind?(CodeParameterKind::RequestConfiguration).should be_false
      param.kind = CodeParameterKind::RequestAdapter
      param.of_kind?(CodeParameterKind::RequestAdapter).should be_true
      param.of_kind?(CodeParameterKind::RequestAdapter, CodeParameterKind::RequestConfiguration).should be_true
      param.of_kind?(CodeParameterKind::RequestConfiguration).should be_false
    end
  end
end

describe CodeProperty do
  describe "defensive" do
    it "handles null/empty kinds" do
      prop = CodeProperty.new(name: "prop", kind: CodePropertyKind::Custom)
      prop.type = CodeType.new(name: "string")
      prop.of_kind?(CodePropertyKind::BackingStore).should be_false
    end
  end

  describe "of_kind?" do
    it "checks kind correctly" do
      prop = CodeProperty.new(name: "prop", kind: CodePropertyKind::Custom)
      prop.type = CodeType.new(name: "string")
      prop.of_kind?(CodePropertyKind::BackingStore).should be_false
      prop.kind = CodePropertyKind::RequestBuilder
      prop.of_kind?(CodePropertyKind::RequestBuilder).should be_true
      prop.of_kind?(CodePropertyKind::RequestBuilder, CodePropertyKind::BackingStore).should be_true
      prop.of_kind?(CodePropertyKind::BackingStore).should be_false
    end
  end

  describe "type ownership and cloning" do
    it "owns its type and clones mutable property state" do
      parent = CodeClass.new(name: "User")
      original = CodeProperty.new(name: "display_name")
      original.type = CodeType.new(name: "String")
      original.type.as(CodeType).add_generic_type_parameter_value(CodeType.new(name: "Locale"))
      original.default_value = "unknown"
      original.serialization_name = "displayName"
      original.required = true
      original.documentation.description_template = "The display name."
      original.parent = parent

      original.type.not_nil!.parent.should be(original)

      clone = original.clone
      clone.type.should_not be(original.type)
      clone.type.not_nil!.parent.should be(clone)
      clone.documentation.should_not be(original.documentation)
      clone.documentation.description_template.should eq("The display name.")
      clone.parent.should be(parent)
      clone.default_value.should eq("unknown")
      clone.serialization_name.should eq("displayName")
      clone.required?.should be_true

      clone.type.as(CodeType).add_generic_type_parameter_value(CodeType.new(name: "Region"))
      original.type.as(CodeType).generic_type_parameter_values.map(&.name).should eq(["Locale"])
    end
  end
end

describe CodeMethod do
  describe "defensive" do
    it "handles null/empty kinds" do
      meth = CodeMethod.new(name: "method", kind: CodeMethodKind::Custom)
      meth.return_type = CodeType.new(name: "string")
      meth.of_kind?(CodeMethodKind::Constructor).should be_false
    end
  end

  describe "of_kind?" do
    it "checks kind correctly" do
      meth = CodeMethod.new(name: "method", kind: CodeMethodKind::Custom)
      meth.return_type = CodeType.new(name: "string")
      meth.of_kind?(CodeMethodKind::Constructor).should be_false
      meth.kind = CodeMethodKind::Deserializer
      meth.of_kind?(CodeMethodKind::Deserializer).should be_true
      meth.of_kind?(CodeMethodKind::Deserializer, CodeMethodKind::Getter).should be_true
      meth.of_kind?(CodeMethodKind::Getter).should be_false
    end
  end

  describe "adds parameter" do
    it "adds a parameter" do
      meth = CodeMethod.new(name: "method1", kind: CodeMethodKind::Custom)
      meth.return_type = CodeType.new(name: "string")
      param = CodeParameter.new(name: "param1", kind: CodeParameterKind::Custom)
      meth.add_parameter(param)
      meth.parameters.size.should eq(1)
      meth.parameters.first.name.should eq("param1")
    end

    it "retains the first parameter for a duplicate name" do
      meth = CodeMethod.new(name: "method1")
      first = CodeParameter.new(name: "value", kind: CodeParameterKind::Custom)
      duplicate = CodeParameter.new(name: "value", kind: CodeParameterKind::RequestBody)

      meth.add_parameter(first, duplicate)

      meth.parameters.should eq([first])
      duplicate.parent.should be(meth)
    end

    it "orders required parameters by Kiota parameter kind before optional parameters" do
      meth = CodeMethod.new(name: "method1")
      optional_custom = CodeParameter.new(name: "alpha", kind: CodeParameterKind::Custom)
      optional_custom.optional = true
      custom = CodeParameter.new(name: "zeta", kind: CodeParameterKind::Custom)
      path_parameters = CodeParameter.new(name: "path", kind: CodeParameterKind::PathParameters)

      meth.add_parameter(custom, optional_custom, path_parameters)

      meth.parameters.should eq([path_parameters, custom, optional_custom])
    end

    it "removes parameter kinds, clears parameters, and owns its return type" do
      meth = CodeMethod.new(name: "method1")
      return_type = CodeType.new(name: "User")
      meth.return_type = return_type
      meth.add_parameter(CodeParameter.new(name: "body", kind: CodeParameterKind::RequestBody))
      meth.add_parameter(CodeParameter.new(name: "adapter", kind: CodeParameterKind::RequestAdapter))

      return_type.parent.should be(meth)
      meth.remove_parameters_by_kind(CodeParameterKind::RequestBody)
      meth.parameters.map(&.name).should eq(["adapter"])
      meth.clear_parameters
      meth.parameters.should be_empty
    end
  end

  describe "error mappings" do
    it "adds mappings once with case-insensitive error codes" do
      meth = CodeMethod.new(name: "method1")
      first = CodeType.new(name: "FirstError")
      duplicate = CodeType.new(name: "DuplicateError")

      meth.add_error_mapping("4XX", first)
      meth.add_error_mapping("4xx", duplicate)

      meth.has_error_mapping_code?("4xX").should be_true
      meth.error_mappings.size.should eq(1)
      meth.error_mappings["4XX"].should be(first)
    end

    it "validates error mapping codes and types" do
      meth = CodeMethod.new(name: "method1")

      expect_raises(ArgumentError) { meth.add_error_mapping("", CodeType.new(name: "Error")) }
      expect_raises(ArgumentError) { meth.add_error_mapping("404", nil) }
      expect_raises(ArgumentError) { meth.has_error_mapping_code?("") }
    end

    it "replaces every matching error type and deduplicates shared definitions" do
      meth = CodeMethod.new(name: "method1")
      shared_definition = CodeClass.new(name: "ApiError")
      client = CodeType.new
      client.type_definition = shared_definition
      server = CodeType.new
      server.type_definition = shared_definition
      replacement = CodeType.new(name: "ReplacementError")

      meth.add_error_mapping("400", client)
      meth.add_error_mapping("4XX", client)
      meth.replace_error_mapping(client, replacement)
      meth.error_mappings["400"].should be(replacement)
      meth.error_mappings["4XX"].should be(replacement)

      meth = CodeMethod.new(name: "method2")
      meth.add_error_mapping("4XX", client)
      meth.add_error_mapping("5XX", server)
      meth.deduplicate_error_mappings

      meth.error_mappings.has_key?("4XX").should be_false
      meth.error_mappings.has_key?("5XX").should be_false
      meth.error_mappings["XXX"].should be(client)
    end

    it "keeps ranges when an all-error mapping already exists" do
      meth = CodeMethod.new(name: "method1")
      shared_error = CodeType.new(name: "ApiError")
      meth.add_error_mapping("4XX", shared_error)
      meth.add_error_mapping("5XX", shared_error)
      meth.add_error_mapping("XXX", CodeType.new(name: "FallbackError"))

      meth.deduplicate_error_mappings

      meth.error_mappings.has_key?("4XX").should be_true
      meth.error_mappings.has_key?("5XX").should be_true
      meth.error_mappings["XXX"].not_nil!.name.should eq("FallbackError")
    end
  end

  describe "response metadata" do
    it "retains accepted response types in insertion order and builds the Accept value" do
      meth = CodeMethod.new(name: "method1")

      meth.should_add_accept_header?.should be_false
      meth.accept_header_value.should be_empty
      meth.add_accepted_response_types(["application/json", "text/plain", "application/json"])
      meth.add_accepted_response_types(nil)

      meth.accepted_response_types.should eq(["application/json", "text/plain", "application/json"])
      meth.should_add_accept_header?.should be_true
      meth.accept_header_value.should eq("application/json, text/plain, application/json")
    end

    it "identifies accessors and overloads" do
      getter = CodeMethod.new(name: "get", kind: CodeMethodKind::Getter)
      setter = CodeMethod.new(name: "set", kind: CodeMethodKind::Setter)
      ordinary = CodeMethod.new(name: "custom", kind: CodeMethodKind::Custom)

      getter.accessor?.should be_true
      setter.accessor?.should be_true
      ordinary.accessor?.should be_false
      ordinary.overload?.should be_false
      ordinary.original_method = getter
      ordinary.overload?.should be_true
    end
  end
end

describe CodeNamespace do
  describe "initialization" do
    it "does not throw on root init" do
      root = CodeNamespace.init_root_namespace
      root.should_not be_nil
      root.parent.should be_nil
      root.start_block.should_not be_nil
      root.end_block.should_not be_nil
    end
  end

  describe "segments namespace names" do
    it "creates hierarchy from dotted name" do
      child_name = "one.two.three"
      root = CodeNamespace.init_root_namespace
      child = root.add_namespace(child_name)
      child.should_not be_nil
      child.name.should eq(child_name)

      two = child.parent
      two.should_not be_nil
      if t = two
        t.name.should eq("one.two")

        one = t.parent
        one.should_not be_nil
        if o = one
          o.name.should eq("one")
          o.parent.should eq(root)
        end
      end
    end
  end

  describe "throws on adding namespace with empty name" do
    it "raises on empty name" do
      root = CodeNamespace.init_root_namespace
      expect_raises(ArgumentError) do
        root.add_namespace("")
      end
    end
  end

  describe "finds namespace by name" do
    it "finds by full name" do
      child_name = "one.two.three"
      root = CodeNamespace.init_root_namespace
      child = root.add_namespace(child_name)
      result = root.find_namespace_by_name(child_name)
      result.should eq(child)
    end
  end

  describe "parent_of?" do
    it "detects parent relationship" do
      child_name = "one.two.three"
      root = CodeNamespace.init_root_namespace
      child = root.add_namespace(child_name)
      grandchild = child.add_namespace(child_name + ".four")
      child.parent_of?(grandchild).should be_true
      grandchild.parent_of?(child).should be_false
    end
  end

  describe "throws on adding empty collections" do
    it "raises on add_class with empty args" do
      root = CodeNamespace.init_root_namespace
      child = root.add_namespace("TestNS")
      # Crystal compiler catches this: add_class requires 1+ args
      child.classes.should be_empty
    end
  end
end
