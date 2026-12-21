module OpenApiGenerator
  module CodeDOM
    enum CodeClassKind
      Custom
      Model
      RequestBuilder
      QueryParameters
      ErrorModel
    end

    class CodeClass < ProprietableBlock(CodeClassKind, ProprietableBlockDeclaration)
      include ITypeDefinition

      @properties_by_wire_name : Hash(String, CodeProperty)
      @property_names : Set(String)

      property discriminator_property_name : String? = nil
      property discriminator_mapping : Hash(String, String) = {} of String => String
      property base_class : CodeClass? = nil
      property parent_class_name : String = ""
      property api_root_url : String = ""
      property module_wrappers : Array(String) = [] of String
      property original_composed_type : CodeComposedTypeBase? = nil

      def initialize(name : String = "")
        super(name)
        @properties_by_wire_name = {} of String => CodeProperty
        @property_names = Set(String).new
      end

      # Kiota identifies Custom and QueryParameter properties by their wire
      # name, while generated names must remain unique within a class.
      def add_property(property1 : CodeProperty, *properties) : Array(CodeProperty)
        all_properties = [property1]
        properties.each { |item| all_properties << item }
        all_properties.each do |property|
          disambiguate_property_name(property) if property.of_kind?(CodePropertyKind::Custom, CodePropertyKind::QueryParameter)
        end

        added = super(property1, *properties)
        added.each do |property|
          @properties_by_wire_name[property.wire_name.downcase] ||= property
          @property_names << property.name.downcase
        end
        added
      end

      def contains_property_with_wire_name?(wire_name : String) : Bool
        @properties_by_wire_name.has_key?(wire_name.downcase)
      end

      def rename_child_element(old_name : String, new_name : String)
        property = find_child_by_name(old_name, find_in_child_elements: false).as?(CodeProperty)
        @properties_by_wire_name.delete(property.wire_name.downcase) if property
        @property_names.delete(property.name.downcase) if property
        super
        @properties_by_wire_name[property.wire_name.downcase] ||= property if property
        @property_names << property.name.downcase if property
      end

      def remove_child_element_by_name(*names : String)
        names.each do |name|
          if property = find_child_by_name(name, find_in_child_elements: false).as?(CodeProperty)
            @properties_by_wire_name.delete(property.wire_name.downcase)
            @property_names.delete(property.name.downcase)
          end
        end
        super
      end

      def add_child_element(child : CodeElement)
        add_range(child)
      end

      private def disambiguate_property_name(property : CodeProperty) : Nil
        if original = original_property_defined_from_base_type(property.wire_name)
          property.name = original.name
          property.serialization_name = original.serialization_name
          property.original_property_from_base_type = original
          return
        end

        unique_name = resolve_unique_property_name(property.name)
        return if unique_name == property.name

        property.serialization_name = property.name if property.serialization_name.empty?
        property.name = unique_name
      end

      private def resolve_unique_property_name(name : String) : String
        return name unless property_named?(name)

        name_with_type = if kind == CodeClassKind::QueryParameters
                           name
                         else
                           "#{self.name}#{name[0].upcase}#{name[1..]}"
                         end
        return name_with_type if kind != CodeClassKind::QueryParameters && !property_named?(name_with_type)

        suffix = 0
        loop do
          candidate = "#{name_with_type}#{suffix}"
          return candidate unless property_named?(candidate)
          suffix += 1
        end
      end

      private def property_named?(name : String) : Bool
        @property_names.includes?(name.downcase)
      end

      protected def original_property_defined_from_base_type(wire_name : String) : CodeProperty?
        return nil unless parent = base_class

        if property = parent.property_with_wire_name(wire_name)
          return property unless property.exists_in_base_type? || property.of_kind?(CodePropertyKind::AdditionalData, CodePropertyKind::BackingStore)
        end
        parent.original_property_defined_from_base_type(wire_name)
      end

      protected def property_with_wire_name(wire_name : String) : CodeProperty?
        @properties_by_wire_name[wire_name.downcase]?
      end
    end
  end
end
