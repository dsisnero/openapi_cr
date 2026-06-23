module OpenApiGenerator
  module Codegen
    class LanguageWriter
      INDENT_SIZE = 2

      property indent_level : Int32 = 0
      getter output : IO

      def initialize(@output : IO)
      end

      def line(text : String) : Nil
        @output << " " * (indent_level * INDENT_SIZE) << text << '\n'
      end

      def inline(text : String) : Nil
        @output << text
      end

      def start_block(opener : String = "") : Nil
        line(opener) unless opener.empty?
        @indent_level += 1
      end

      def close_block(closer : String = "end") : Nil
        @indent_level -= 1
        line(closer)
      end

      def blank_line : Nil
        @output << '\n'
      end
    end
  end
end
