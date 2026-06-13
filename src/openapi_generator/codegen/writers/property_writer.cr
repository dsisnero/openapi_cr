module OpenapiGenerator
  module Codegen
    class PropertyWriter
      def write(writer : LanguageWriter, prop : CodeDOM::CodeProperty, for_model : Bool = false) : Nil
        type_name = CrystalConventions.crystal_type(prop.type.try(&.name))
        suffix = (for_model && !prop.required?) ? "?" : ""

        if for_model && (sn = prop.serialization_name) && !sn.empty? && sn != prop.name
          writer.line("@[JSON::Field(key: \"#{sn}\")]")
        end

        case prop.kind
        when CodeDOM::CodePropertyKind::RequestBuilder
          writer.line("getter #{prop.name} : #{type_name}")
        else
          writer.line("property #{prop.name} : #{type_name}#{suffix}")
        end
      end
    end
  end
end
