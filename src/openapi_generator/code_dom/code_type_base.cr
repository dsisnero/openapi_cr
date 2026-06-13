module OpenapiGenerator
  module CodeDOM
    enum CodeTypeCollectionKind
      None
      Array
      Complex
    end

    abstract class CodeTypeBase < CodeTerminal
      @action_of : Bool = false
      @nullable : Bool = true

      def action_of : Bool
        @action_of
      end

      def action_of=(value : Bool)
        @action_of = value
      end

      def nullable? : Bool
        @nullable
      end

      def nullable=(value : Bool)
        @nullable = value
      end

      property collection_kind : CodeTypeCollectionKind = CodeTypeCollectionKind::None

      def collection? : Bool
        collection_kind != CodeTypeCollectionKind::None
      end

      def array? : Bool
        collection_kind == CodeTypeCollectionKind::Array
      end

      def all_types : Array(CodeType)
        if self.is_a?(CodeType)
          [self]
        elsif self.is_a?(CodeComposedTypeBase)
          self.as(CodeComposedTypeBase).types
        else
          [] of CodeType
        end
      end
    end
  end
end
