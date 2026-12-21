module OpenApiGenerator
  module Codegen
    module CrystalConventions
      TYPE_MAP = {
        "string"        => "String",
        "integer"       => "Int32",
        "int32"         => "Int32",
        "int64"         => "Int64",
        "number"        => "Float64",
        "float"         => "Float64",
        "double"        => "Float64",
        "decimal"       => "Float64",
        "float64"       => "Float64",
        "boolean"       => "Bool",
        "bool"          => "Bool",
        "binary"        => "Bytes",
        "date-time"     => "Time",
        "date"          => "Time",
        "time"          => "Time",
        "void"          => "Nil",
        "multipartbody" => "OpenApi::Http::MultipartBody",
      }

      def self.crystal_type(code_type_name : String?) : String
        return "Nil" unless code_type_name
        TYPE_MAP[code_type_name.downcase]? || if code_type_name == "array"
          "Array(JSON::Any)"
        else
          if code_type_name[0]?.try(&.ascii_lowercase?)
            code_type_name[0].upcase + code_type_name[1..]
          else
            code_type_name
          end
        end
      end
    end
  end
end
