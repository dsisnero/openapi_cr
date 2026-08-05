module OpenApiGenerator
  module CodeDOM
    class CodeType < CodeTypeBase
      property type_definition : CodeElement?
      property namespace_name : String = ""
      @external : Bool = false
      @generic_type_parameter_values : Array(CodeType)

      def initialize(name : String = "", @namespace_name : String = "")
        super(name)
        @generic_type_parameter_values = [] of CodeType
      end

      def external? : Bool
        @external
      end

      def external=(value : Bool)
        @external = value
      end

      def name : String
        if external?
          super
        elsif td = type_definition
          td.name
        else
          super
        end
      end

      def name=(value : String)
        if !external? && (td = type_definition)
          td.name = value
        else
          super(value)
        end
      end

      # Core-type refinement changes the spelling of a reference (for example,
      # `object` to `JSON::Any`) without renaming the declaration it may point to.
      def replace_reference_name(value : String) : Nil
        @name = value
      end

      def generic_type_parameter_values : Array(CodeType)
        @generic_type_parameter_values
      end

      def add_generic_type_parameter_value(*types : CodeType)
        return if types.empty?
        types.each do |type|
          ensure_elements_are_children(type)
          @generic_type_parameter_values << type
        end
      end
    end
  end
end
