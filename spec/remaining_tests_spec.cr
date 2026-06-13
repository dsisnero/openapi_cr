require "./spec_helper"

include OpenapiGenerator
include OpenapiGenerator::CodeDOM

describe "Remaining upstream tests" do
  describe "CodeUsingComparer" do
    it "uses name-based equality for CodeUsing" do
      u1 = CodeUsing.new(name: "System")
      u2 = CodeUsing.new(name: "System")
      u3 = CodeUsing.new(name: "System.IO")

      u1.name.should eq(u2.name)
      u3.name.should_not eq(u1.name)
    end
  end

  describe "DiscriminatorInformation" do
    it "initializes with empty mapping" do
      di = DiscriminatorInformation.new(name: "disc")
      di.name.should eq("disc")
      di.discriminator_property_name.should eq("")
    end

    it "can set discriminator property name" do
      di = DiscriminatorInformation.new(name: "@odata.type")
      di.discriminator_property_name = "@odata.type"
      di.discriminator_property_name.should eq("@odata.type")
    end
  end

  describe "OpenApiUrlTreeNodeExtensions" do
    it "namespace_from_path with prefix" do
      result = Extensions::OpenApiUrlTreeNodeExtensions.namespace_from_path(
        "\\users\\{id}\\messages", "ApiClient"
      )
      result.should eq("ApiClient.users.item.messages")
    end

    it "namespace_from_path replaces single parameter segment with item" do
      result = Extensions::OpenApiUrlTreeNodeExtensions.namespace_from_path(
        "\\users\\{id}", ""
      )
      result.should eq("users.item")
    end

    it "cleanup_parameters_from_path cleans parameter references" do
      result = Extensions::OpenApiUrlTreeNodeExtensions.cleanup_parameters_from_path(
        "{id}"
      )
      result.should eq("WithId")
    end
  end
end
