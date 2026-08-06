require "../spec_helper"

include OpenApiGenerator::CodeDOM

describe IDeprecableElement do
  it "can be included by elements with deprecation" do
    # Verify the module is defined and can be included
    typeof(IDeprecableElement).should_not be_nil
  end
end

describe IAccessibleElement do
  it "can be included by elements with access modifier" do
    typeof(IAccessibleElement).should_not be_nil
  end
end

describe IAlternativeName do
  it "can be included by elements with alternative names" do
    typeof(IAlternativeName).should_not be_nil
  end
end

describe ITypeDefinition do
  it "is defined" do
    typeof(ITypeDefinition).should_not be_nil
  end
end

describe NamespaceDifferentialTracker do
  describe "#state" do
    it "returns Same when no moves" do
      tracker = NamespaceDifferentialTracker.new
      tracker.state.should eq(NamespaceDifferentialTrackerState::Same)
    end

    it "returns Upwards when only upwards moves" do
      tracker = NamespaceDifferentialTracker.new
      tracker.upwards_moves_count = 3
      tracker.state.should eq(NamespaceDifferentialTrackerState::Upwards)
    end

    it "returns Downwards when only downwards segments" do
      tracker = NamespaceDifferentialTracker.new
      tracker.downwards_segments = ["com", "example"]
      tracker.state.should eq(NamespaceDifferentialTrackerState::Downwards)
    end

    it "returns UpwardsAndThenDownwards when both" do
      tracker = NamespaceDifferentialTracker.new
      tracker.upwards_moves_count = 2
      tracker.downwards_segments = ["child"]
      tracker.state.should eq(NamespaceDifferentialTrackerState::UpwardsAndThenDownwards)
    end
  end
end

describe CodeDocumentation do
  describe "#initialize" do
    it "creates with defaults" do
      doc = CodeDocumentation.new
      doc.description_template.should eq("")
      doc.description_available?.should be_false
      doc.type_references.should be_empty
    end

    it "accepts type references" do
      refs = {"param1" => CodeType.new(name: "String")} of String => CodeTypeBase
      doc = CodeDocumentation.new(type_references: refs)
      doc.type_references.should eq(refs)
    end
  end

  describe "#description_available?" do
    it "returns true when template is set" do
      doc = CodeDocumentation.new
      doc.description_template = "Some description"
      doc.description_available?.should be_true
    end
  end

  describe "#external_documentation_available?" do
    it "returns true when link and label are set" do
      doc = CodeDocumentation.new
      doc.documentation_link = "https://example.com"
      doc.documentation_label = "Docs"
      doc.external_documentation_available?.should be_true
    end

    it "returns false when only link is set" do
      doc = CodeDocumentation.new
      doc.documentation_link = "https://example.com"
      doc.external_documentation_available?.should be_false
    end
  end

  describe "#get_description" do
    it "returns empty for empty template" do
      doc = CodeDocumentation.new
      result = doc.get_description(->(t : CodeTypeBase) : String { t.name })
      result.should eq("")
    end

    it "replaces type reference tokens" do
      refs = {
        "param1" => CodeType.new(name: "String"),
        "param2" => CodeType.new(name: "Int32"),
      } of String => CodeTypeBase
      doc = CodeDocumentation.new(type_references: refs)
      doc.description_template = "Parameter is {param1} and {param2}"

      result = doc.get_description(->(t : CodeTypeBase) : String { t.name })
      result.should eq("Parameter is String and Int32")
    end

    it "applies prefix and suffix" do
      refs = {"type" => CodeType.new(name: "String")} of String => CodeTypeBase
      doc = CodeDocumentation.new(type_references: refs)
      doc.description_template = "Type is {type}"

      result = doc.get_description(->(t : CodeTypeBase) : String { t.name },
        type_reference_prefix: "`",
        type_reference_suffix: "`")
      result.should eq("Type is `String`")
    end

    it "replaces type-reference tokens case-insensitively" do
      refs = {"model" => CodeType.new(name: "User")} of String => CodeTypeBase
      doc = CodeDocumentation.new(type_references: refs)
      doc.description_template = "Returns {MODEL}."

      doc.get_description(->(type : CodeTypeBase) : String { type.name }).should eq("Returns User.")
    end

    it "falls back to the resolver for an empty composed reference" do
      union = CodeUnionType.new(name: "Result")
      doc = CodeDocumentation.new(type_references: {"result" => union} of String => CodeTypeBase)
      doc.description_template = "Returns {result}."

      doc.get_description(->(type : CodeTypeBase) : String { type.name }).should eq("Returns Result.")
    end
  end

  describe "#clone" do
    it "copies documentation state and isolates the type-reference dictionary" do
      model = CodeType.new(name: "User")
      original = CodeDocumentation.new(type_references: {"model" => model} of String => CodeTypeBase)
      original.description_template = "Returns {model}."
      original.documentation_link = "https://example.com/docs"
      original.documentation_label = "More details"

      clone = original.clone
      clone.type_references["other"] = CodeType.new(name: "Group")

      clone.should_not be(original)
      clone.description_template.should eq(original.description_template)
      clone.documentation_link.should eq(original.documentation_link)
      clone.documentation_label.should eq(original.documentation_label)
      clone.type_references["model"].should be(model)
      original.type_references.has_key?("other").should be_false
    end
  end
end
