require "../spec_helper"

include OpenapiGenerator::CodeDOM

enum TestKind
  Alpha
  Beta
  Gamma
end

class TestTerminalWithKind < CodeTerminalWithKind(TestKind)
end

describe CodeTerminalWithKind do
  describe "#kind" do
    it "defaults to the enum default" do
      term = TestTerminalWithKind.new(name: "test")
      term.kind.should eq(TestKind::Alpha)
    end

    it "can be set and read" do
      term = TestTerminalWithKind.new(name: "test")
      term.kind = TestKind::Beta
      term.kind.should eq(TestKind::Beta)
    end
  end

  describe "#of_kind?" do
    it "returns true when kind matches" do
      term = TestTerminalWithKind.new(name: "test")
      term.kind = TestKind::Beta
      term.of_kind?(TestKind::Beta).should be_true
    end

    it "returns true when kind is in the list" do
      term = TestTerminalWithKind.new(name: "test")
      term.kind = TestKind::Alpha
      term.of_kind?(TestKind::Alpha, TestKind::Beta).should be_true
    end

    it "returns false when kind does not match" do
      term = TestTerminalWithKind.new(name: "test")
      term.kind = TestKind::Alpha
      term.of_kind?(TestKind::Gamma).should be_false
    end

    it "returns false when no matching kinds" do
      term = TestTerminalWithKind.new(name: "test")
      term.kind = TestKind::Alpha
      term.of_kind?(TestKind::Gamma).should be_false
    end
  end
end
