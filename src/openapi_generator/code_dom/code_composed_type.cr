module OpenApiGenerator
  module CodeDOM
    module IDiscriminatorInformationHolder
      abstract def discriminator_information : DiscriminatorInformation
      abstract def discriminator_information=(value : DiscriminatorInformation)
    end

    abstract class CodeComposedTypeBase < CodeTypeBase
      include IDiscriminatorInformationHolder

      @types : Hash(String, CodeType)
      @discriminator_information : DiscriminatorInformation?
      property target_namespace : CodeNamespace?

      def initialize(name : String = "")
        super(name)
        @types = {} of String => CodeType
        @discriminator_information = nil
      end

      def add_type(*code_types : CodeType)
        return if code_types.empty?
        code_types.each do |code_type|
          ensure_elements_are_children(code_type)
          key = normalize_key(code_type)
          raise "type #{code_type.name} already added" if @types.has_key?(key)
          @types[key] = code_type
        end
      end

      def contains_type?(code_type : CodeType) : Bool
        @types.has_key?(normalize_key(code_type))
      end

      def set_types(*code_types : CodeType)
        @types.clear
        code_types.each { |code_type| add_type(code_type) }
      end

      def types : Array(CodeType)
        @types.values.sort_by!(&.name)
      end

      def discriminator_information : DiscriminatorInformation
        if di = @discriminator_information
          return di
        end
        new_di = DiscriminatorInformation.new
        ensure_elements_are_children(new_di)
        @discriminator_information = new_di
        new_di
      end

      def discriminator_information=(value : DiscriminatorInformation)
        ensure_elements_are_children(value)
        @discriminator_information = value
      end

      def clone : CodeComposedTypeBase
        copy = case self
               when CodeUnionType        then CodeUnionType.new(name)
               when CodeIntersectionType then CodeIntersectionType.new(name)
               else                           raise "unknown composed type #{self.class}"
               end
        copy.collection_kind = collection_kind
        copy.nullable = nullable?
        copy.action_of = action_of
        copy.target_namespace = target_namespace
        types.each { |type| copy.add_type(type.clone) }
        if discriminator = @discriminator_information
          information = DiscriminatorInformation.new
          information.discriminator_property_name = discriminator.discriminator_property_name
          copy.discriminator_information = information
        end
        copy.parent = parent
        copy
      end

      private def normalize_key(code_type : CodeType) : String
        "#{code_type.name}_#{code_type.collection_kind}"
      end
    end

    class CodeUnionType < CodeComposedTypeBase
    end

    class CodeIntersectionType < CodeComposedTypeBase
    end
  end
end
