module OpenApiGenerator
  module CodeDOM
    module IAccessibleElement
      abstract def access : AccessModifier
      abstract def access=(value : AccessModifier)
    end
  end
end
