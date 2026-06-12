module OpenapiCr
  module CodeDOM
    class CodeProperty < CodeTerminalWithKind(CodePropertyKind)
      property type : CodeType?
      property default_value : String = ""
      property serialization_name : String = ""
    end
  end
end
