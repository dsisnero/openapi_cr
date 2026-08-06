module OpenApiGenerator
  module CodeDOM
    class CodeDocumentation
      property description_template : String = ""
      property documentation_label : String = ""
      property documentation_link : String?

      @description_available : Bool = false
      @external_documentation_available : Bool = false
      @type_references : Hash(String, CodeTypeBase)

      def initialize(type_references : Hash(String, CodeTypeBase)? = nil)
        @type_references = type_references ? type_references.dup : {} of String => CodeTypeBase
      end

      def type_references : Hash(String, CodeTypeBase)
        @type_references
      end

      def description_available? : Bool
        !description_template.empty?
      end

      def external_documentation_available? : Bool
        !documentation_link.nil? && !documentation_label.empty?
      end

      def get_description(type_reference_resolver : Proc(CodeTypeBase, String),
                          type_reference_prefix : String? = nil,
                          type_reference_suffix : String? = nil,
                          normalization_func : Proc(String, String)? = nil) : String
        return "" if description_template.empty?

        description = if nf = normalization_func
                        nf.call(description_template)
                      else
                        description_template
                      end

        @type_references.each do |key, value|
          resolved = resolve_type_reference(value, type_reference_resolver, type_reference_prefix, type_reference_suffix)
          description = description.gsub(Regex.new("\\{#{Regex.escape(key)}\\}", Regex::Options::IGNORE_CASE), resolved) unless resolved.empty?
        end

        description
      end

      def clone : CodeDocumentation
        copy = CodeDocumentation.new(type_references: @type_references.dup)
        copy.description_template = description_template
        copy.documentation_link = documentation_link.try(&.dup)
        copy.documentation_label = documentation_label
        copy
      end

      private def resolve_type_reference(value : CodeTypeBase,
                                         resolver : Proc(CodeTypeBase, String),
                                         prefix : String?,
                                         suffix : String?) : String
        case value
        when CodeComposedTypeBase
          resolved = value.types.map { |type| "#{prefix}#{resolver.call(type)}#{suffix}" }.sort!.join(", ")
          resolved.empty? ? resolver.call(value) : resolved
        else
          "#{prefix}#{resolver.call(value)}#{suffix}"
        end
      end
    end
  end
end
