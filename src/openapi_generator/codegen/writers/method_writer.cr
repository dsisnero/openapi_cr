module OpenapiGenerator
  module Codegen
    class MethodWriter
      def write(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        write_executor_method(writer, meth)
        writer.blank_line
        write_request_info_method(writer, meth)
      end

      def write_executor_only(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        write_executor_method(writer, meth)
      end

      private def write_executor_method(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        params = build_params(meth)
        return_type = build_return_type(meth)

        signature = if params.empty?
                      "def #{meth.name}(request_configuration : RequestConfiguration? = nil) : #{return_type}"
                    else
                      "def #{meth.name}(#{params}, request_configuration : RequestConfiguration? = nil) : #{return_type}"
                    end

        writer.start_block(signature)
        writer.line("request_info = to_#{meth.name}_request_information(request_configuration)")
        return_type_name = meth.return_type.try(&.name) || "Nil"
        return_type_name = CrystalConventions.crystal_type(return_type_name)
        writer.line("@request_adapter.send(request_info, #{return_type_name})")
        writer.close_block
      end

      private def write_request_info_method(writer : LanguageWriter, meth : CodeDOM::CodeMethod) : Nil
        signature = "private def to_#{meth.name}_request_information(request_configuration : RequestConfiguration?) : RequestInfo"

        writer.start_block(signature)
        writer.line("RequestInfo.new(")
        writer.line("  http_method: \"#{http_method_for(meth)}\",")
        writer.line("  url_template: \"{+baseurl}#{path_for(meth)}\",")
        writer.line("  path_parameters: @path_parameters")
        writer.line(")")
        writer.close_block
      end

      private def http_method_for(meth : CodeDOM::CodeMethod) : String
        case meth.http_method
        when CodeDOM::HttpMethod::Get     then "GET"
        when CodeDOM::HttpMethod::Post    then "POST"
        when CodeDOM::HttpMethod::Put     then "PUT"
        when CodeDOM::HttpMethod::Patch   then "PATCH"
        when CodeDOM::HttpMethod::Delete  then "DELETE"
        when CodeDOM::HttpMethod::Options then "OPTIONS"
        when CodeDOM::HttpMethod::Head    then "HEAD"
        else                                   "GET"
        end
      end

      private def path_for(meth : CodeDOM::CodeMethod) : String
        meth.path_segment.empty? ? meth.name : meth.path_segment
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
    end
  end
end
