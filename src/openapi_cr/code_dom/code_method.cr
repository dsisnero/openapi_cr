module OpenapiCr
  module CodeDOM
    class CodeMethod < CodeTerminalWithKind(CodeMethodKind)
      property return_type : CodeType?
      property accessed_property : CodeProperty?
      @async : Bool = false
      @static : Bool = false
      @abstract : Bool = false

      def async? : Bool
        @async
      end

      def async=(value : Bool)
        @async = value
      end

      def static? : Bool
        @static
      end

      def static=(value : Bool)
        @static = value
      end

      def abstract? : Bool
        @abstract
      end

      def abstract=(value : Bool)
        @abstract = value
      end
    end
  end
end
