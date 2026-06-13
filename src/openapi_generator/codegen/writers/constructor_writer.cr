module OpenapiGenerator
  module Codegen
    class ConstructorWriter
      def write(writer : LanguageWriter, klass : CodeDOM::CodeClass) : Nil
        params = ["@request_adapter : RequestAdapter"]

        if klass.kind == CodeDOM::CodeClassKind::RequestBuilder
          params.unshift("@path_parameters : Hash(String, String)")
        end

        signature = "def initialize(#{params.join(", ")})"
        writer.start_block(signature)
        writer.close_block
      end
    end
  end
end
