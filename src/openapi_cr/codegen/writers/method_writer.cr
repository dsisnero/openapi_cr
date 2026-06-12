module OpenapiCr
  module Codegen
    class MethodWriter
      def write(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        params = build_params(meth)
        return_type = build_return_type(meth)

        signature = if params.empty?
                      "def #{meth.name} : #{return_type}"
                    else
                      "def #{meth.name}(#{params}) : #{return_type}"
                    end

        writer.start_block(signature)
        write_body(writer, meth)
        writer.close_block
      end

      private def build_params(meth : CodeDOM::CodeMethod) : String
        meth.parameters.map do |param|
          type_name = CrystalConventions.crystal_type(param.type.try(&.name))
          "#{param.name} : #{type_name}"
        end.join(", ")
      end

      private def build_return_type(meth : CodeDOM::CodeMethod) : String
        if (rt = meth.return_type) && (name = rt.name) && !name.empty?
          resolved = CrystalConventions.crystal_type(name)
          "Channel(#{resolved})"
        else
          "Channel(Nil)"
        end
      end

      private def write_body(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        writer.line("request_info = to_#{meth.name}_request_information")
        return_type_name = meth.return_type.try(&.name) || "Nil"
        return_type_name = CrystalConventions.crystal_type(return_type_name)
        writer.line("@request_adapter.send(request_info, #{return_type_name})")
      end
    end
  end
end
