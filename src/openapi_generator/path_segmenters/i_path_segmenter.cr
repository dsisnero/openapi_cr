module OpenApiGenerator
  module PathSegmenters
    module IPathSegmenter
      abstract def get_path(current_namespace : CodeDOM::CodeNamespace, current_element : CodeDOM::CodeElement, should_normalize_path : Bool = true) : String
    end
  end
end
