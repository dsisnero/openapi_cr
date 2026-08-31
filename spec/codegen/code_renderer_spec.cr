require "../spec_helper"

include OpenApiGenerator
include OpenApiGenerator::Codegen

describe CrystalConventions do
  describe ".crystal_type" do
    it "maps string to String" do
      CrystalConventions.crystal_type("string").should eq("String")
    end

    it "maps integer to Int32" do
      CrystalConventions.crystal_type("integer").should eq("Int32")
    end

    it "maps int64 to Int64" do
      CrystalConventions.crystal_type("int64").should eq("Int64")
    end

    it "maps number to Float64" do
      CrystalConventions.crystal_type("number").should eq("Float64")
    end

    it "maps decimal to Float64" do
      CrystalConventions.crystal_type("decimal").should eq("Float64")
    end

    it "maps boolean to Bool" do
      CrystalConventions.crystal_type("boolean").should eq("Bool")
    end

    it "maps binary to Bytes" do
      CrystalConventions.crystal_type("binary").should eq("Bytes")
    end

    it "maps void to Nil" do
      CrystalConventions.crystal_type("void").should eq("Nil")
    end

    it "maps date-time to Time" do
      CrystalConventions.crystal_type("date-time").should eq("Time")
    end

    it "returns Nil for nil" do
      CrystalConventions.crystal_type(nil).should eq("Nil")
    end

    it "returns unknown types as-is" do
      CrystalConventions.crystal_type("CustomType").should eq("CustomType")
    end

    it "capitalizes first letter of non-primitive lowercase types for nilable syntax" do
      CrystalConventions.crystal_type("reference_numeric").should eq("Reference_numeric")
    end

    it "does not change already-uppercase non-primitive types" do
      CrystalConventions.crystal_type("Reference_numeric").should eq("Reference_numeric")
    end

    it "does not change primitive types (lowercase input still maps)" do
      CrystalConventions.crystal_type("string").should eq("String")
    end
  end
end

describe CodeRenderer do
  describe "#write_element" do
    it "renders a class to a string" do
      io = IO::Memory.new
      writer = LanguageWriter.new(io)
      renderer = CodeRenderer.new("/tmp/output")
      klass = CodeDOM::CodeClass.new(name: "User")
      renderer.write_element(klass, writer)
      output = io.to_s
      output.should contain("class User")
      output.should contain("end")
    end

    it "renders an enum with options to a string" do
      io = IO::Memory.new
      writer = LanguageWriter.new(io)
      renderer = CodeRenderer.new("/tmp/output")
      enum_def = CodeDOM::CodeEnum.new(name: "Status")
      enum_def.add_option(
        CodeDOM::CodeEnumOption.new(name: "Active"),
        CodeDOM::CodeEnumOption.new(name: "Inactive"),
      )
      renderer.write_element(enum_def, writer)
      output = io.to_s
      output.should contain("enum Status")
      output.should contain("  Active")
      output.should contain("  Inactive")
      output.should contain("end")
    end
  end

  describe "#render_to_file" do
    it "writes a class to a file" do
      tmpdir = File.join(Dir.tempdir, "codegen_test_#{Random.rand(99999)}")
      Dir.mkdir(tmpdir)
      renderer = CodeRenderer.new(tmpdir)
      root_ns = CodeDOM::CodeNamespace.init_root_namespace
      ns = root_ns.add_namespace("models")
      klass = CodeDOM::CodeClass.new(name: "User")
      file_path = renderer.render_to_file(klass, ns)
      file_path.should contain("models/user.cr")
      File.exists?(file_path).should be_true
      content = File.read(file_path)
      content.should contain("class User")
      content.should contain("end")
    end

    it "writes an enum to a file" do
      tmpdir = File.join(Dir.tempdir, "codegen_test_#{Random.rand(99999)}")
      Dir.mkdir(tmpdir)
      renderer = CodeRenderer.new(tmpdir)
      root_ns = CodeDOM::CodeNamespace.init_root_namespace
      ns = root_ns.add_namespace("models")
      enum_def = CodeDOM::CodeEnum.new(name: "Status")
      enum_def.add_option(CodeDOM::CodeEnumOption.new(name: "Active"))
      file_path = renderer.render_to_file(enum_def, ns)
      File.exists?(file_path).should be_true
      content = File.read(file_path)
      content.should contain("enum Status")
      content.should contain("Active")
    end
  end
end
