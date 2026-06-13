module OpenapiGenerator
  module CodeDOM
    module IAlternativeName
      abstract def name_escaped? : Bool
      abstract def wire_name : String
      abstract def serialization_name : String
      abstract def serialization_name=(value : String)
    end
  end
end
