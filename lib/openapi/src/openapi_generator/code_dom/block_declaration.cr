module OpenApiGenerator
  module CodeDOM
    class BlockDeclaration < CodeTerminal
      @implements_map : Hash(String, CodeType) = {} of String => CodeType
      getter usings_map : Hash(CodeUsing, Bool) = {} of CodeUsing => Bool

      def usings : Array(CodeUsing)
        usings_map.keys.to_a
      end

      def add_usings(*code_usings : CodeUsing)
        code_usings.each do |code_using|
          raise ArgumentError.new("code_using cannot be nil") if code_using.nil?
          ensure_elements_are_children(code_using)
          usings_map[code_using] = true
        end
      end

      def remove_usings(*code_usings : CodeUsing)
        code_usings.each do |code_using|
          raise ArgumentError.new("code_using cannot be nil") if code_using.nil?
          usings_map.delete(code_using)
        end
      end

      def remove_usings_by_declaration_name(*names : String)
        names.each do |name|
          raise ArgumentError.new("name cannot be empty") if name.empty?
          to_remove = usings_map.keys.select do |using|
            decl_name = using.declaration.try(&.name)
            !decl_name.nil? && decl_name == name
          end
          to_remove.each { |using_to_remove| usings_map.delete(using_to_remove) }
        end
      end

      def add_implements(*types : CodeType)
        types.each do |type|
          raise ArgumentError.new("type cannot be nil") if type.nil?
          ensure_elements_are_children(type)
          @implements_map[type.name] = type
        end
      end

      def find_implement_by_name(name : String) : CodeType?
        raise ArgumentError.new("name cannot be empty") if name.empty?
        @implements_map[name]?
      end
    end

    class BlockEnd < CodeTerminal
    end
  end
end
