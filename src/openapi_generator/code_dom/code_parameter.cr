module OpenApiGenerator
  module CodeDOM
    enum CodeParameterKind
      Custom
      QueryParameter
      Headers
      RequestBody
      SetterValue
      RequestAdapter
      PathParameters
      Options
      Serializer
      BackingStore
      Path
      RawUrl
      Cancellation
      ParseNode
      QueryParametersMapperParameter
      RequestConfiguration
      RequestBodyContentType
      DeserializationTarget
      SerializingDerivedType
    end

    class CodeParameter < CodeTerminalWithKind(CodeParameterKind)
      include IDocumentedElement

      @optional : Bool = false

      def optional? : Bool
        @optional
      end

      def optional=(value : Bool)
        @optional = value
      end

      property default_value : String = ""
      property serialization_name : String = ""
      property possible_values : Array(String) = [] of String
      @type : CodeTypeBase?
      @documentation : CodeDocumentation

      def initialize(name : String = "", kind : CodeParameterKind = CodeParameterKind::Custom)
        super(name: name, kind: kind)
        @documentation = CodeDocumentation.new
      end

      def type : CodeTypeBase?
        @type
      end

      def type=(value : CodeTypeBase?)
        if value
          ensure_elements_are_children(value)
        end
        @type = value
      end

      def documentation : CodeDocumentation
        @documentation
      end

      def wire_name : String
        serialization_name.empty? ? name : serialization_name
      end
    end
  end
end
