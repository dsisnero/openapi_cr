module OpenApiGenerator
  module CodeDOM
    module IBlock
      abstract def add_using(*code_usings : CodeUsing)
      abstract def parent : CodeElement?
      abstract def parent=(parent : CodeElement?)
      abstract def usings : Array(CodeUsing)
      abstract def rename_child_element(old_name : String, new_name : String)
      abstract def find_child_by_name(child_name : String, find_in_child_elements : Bool = true) : ICodeElement?
      abstract def find_child_by_name(child_name : String, max_depth : UInt32) : ICodeElement?
      abstract def find_children_by_name(child_name : String) : Array(ICodeElement)
    end
  end
end
