module OpenapiGenerator
  module CodeDOM
    abstract class CodeTerminalWithKind(T) < CodeTerminal
      property kind : T

      def initialize(name : String = "", @kind : T = T.new(0))
        super(name)
      end

      def of_kind?(kind : T, *kinds) : Bool
        @kind == kind || kinds.any? { |k| k == @kind }
      end
    end
  end
end
