module OpenApiGenerator
  module CodeDOM
    struct DeprecationInformation
      property? is_deprecated : Bool = false
      property description : String = ""
      property version : String = ""
    end
  end
end
