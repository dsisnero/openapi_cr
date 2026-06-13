module OpenapiGenerator
  module CodeDOM
    module ICodeElement
      abstract def name : String
      abstract def name=(value : String)

      abstract def parent : CodeElement?
      abstract def parent=(value : CodeElement?)

      abstract def get_immediate_parent_of_type(type : T.class, item : CodeElement? = nil) : CodeElement forall T
    end
  end
end
