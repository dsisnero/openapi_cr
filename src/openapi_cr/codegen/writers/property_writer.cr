module OpenapiCr
  module Codegen
    class PropertyWriter
      def write(writer : LanguageWriter, prop : CodeDOM::CodeProperty) : Nil
        type_name = CrystalConventions.crystal_type(prop.type.try(&.name))

        case prop.kind
        when CodeDOM::CodePropertyKind::RequestBuilder
          writer.line("getter #{prop.name} : #{type_name}")
        else
          writer.line("property #{prop.name} : #{type_name}")
        end
      end
    end
  end
end
