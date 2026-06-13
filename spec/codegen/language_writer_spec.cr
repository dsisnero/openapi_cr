require "../spec_helper"

include OpenapiGenerator::Codegen

describe LanguageWriter do
  describe "#initialize" do
    it "starts with indent_level 0" do
      writer = LanguageWriter.new(IO::Memory.new)
      writer.indent_level.should eq(0)
    end

    it "uses provided output" do
      io = IO::Memory.new
      writer = LanguageWriter.new(io)
      writer.output.should eq(io)
    end
  end

  describe "#line" do
    it "writes text to output with indent" do
      io = IO::Memory.new
      writer = LanguageWriter.new(io)
      writer.line("class Foo")
      io.to_s.should eq("class Foo\n")
    end

    it "indents based on indent_level" do
      io = IO::Memory.new
      writer = LanguageWriter.new(io)
      writer.indent_level = 2
      writer.line("property name : String")
      io.to_s.should eq("    property name : String\n")
    end
  end

  describe "#start_block / #close_block" do
    it "writes opener and increments indent" do
      io = IO::Memory.new
      writer = LanguageWriter.new(io)
      writer.start_block("class Foo")
      io.to_s.should eq("class Foo\n")
      writer.indent_level.should eq(1)
    end

    it "decrements indent and writes closer" do
      io = IO::Memory.new
      writer = LanguageWriter.new(io)
      writer.indent_level = 1
      writer.close_block("end")
      io.to_s.should eq("end\n")
      writer.indent_level.should eq(0)
    end

    it "composes start_block, line, close_block correctly" do
      io = IO::Memory.new
      writer = LanguageWriter.new(io)
      writer.start_block("class User")
      writer.line("property name : String")
      writer.close_block
      io.to_s.should eq("class User\n  property name : String\nend\n")
    end

    it "defaults closer to 'end'" do
      io = IO::Memory.new
      writer = LanguageWriter.new(io)
      writer.indent_level = 1
      writer.close_block
      io.to_s.should eq("end\n")
    end
  end

  describe "#blank_line" do
    it "writes an empty line" do
      io = IO::Memory.new
      writer = LanguageWriter.new(io)
      writer.blank_line
      io.to_s.should eq("\n")
    end
  end

  describe "#inline" do
    it "writes text without trailing newline" do
      io = IO::Memory.new
      writer = LanguageWriter.new(io)
      writer.inline("include JSON")
      io.to_s.should eq("include JSON")
    end
  end
end
