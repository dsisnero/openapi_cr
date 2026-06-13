module OpenapiGenerator
  module Extensions
    module OpenApiSchemaExtensions
      def self.schema_name(schema : OpenAPI::OpenApiSchema, direct_only : Bool = false) : String
        names = schema_names(schema, direct_only)
        names.last? || ""
      end

      def self.schema_names(schema : OpenAPI::OpenApiSchema, direct_only : Bool = false) : Array(String)
        return [] of String if schema.nil?

        if !direct_only && (items = schema.items)
          return schema_names(items)
        end

        if (ref_id = reference_id(schema)) && !ref_id.empty?
          return [ref_id.split('/').last.split('.').last]
        end

        if !direct_only
          return composed_schema_names(schema)
        end

        [] of String
      end

      private def self.composed_schema_names(schema : OpenAPI::OpenApiSchema) : Array(String)
        {% for field in %w[all_of one_of any_of] %}
          if (arr = schema.{{ field.id }}) && !arr.empty?
            return arr.flat_map { |schema_item| schema_names(schema_item) }.reject(&.empty?)
          end
        {% end %}
        [] of String
      end

      def self.reference_id(schema : OpenAPI::OpenApiSchema) : String?
        schema.ref
      end

      def self.array?(schema : OpenAPI::OpenApiSchema?) : Bool
        return false if schema.nil?
        t = schema.type
        return false unless t == "array"
        items = schema.items
        return false unless items
        enum?(items) || array?(items) || semantically_meaningful?(items)
      end

      def self.object?(schema : OpenAPI::OpenApiSchema?) : Bool
        return false if schema.nil?
        schema.type == "object"
      end

      def self.enum?(schema : OpenAPI::OpenApiSchema?) : Bool
        return false if schema.nil?
        !schema.enum_values.nil?
      end

      def self.referenced_schema?(schema : OpenAPI::OpenApiSchema) : Bool
        !schema.ref.nil?
      end

      def self.has_any_property?(schema : OpenAPI::OpenApiSchema?) : Bool
        return false if schema.nil?
        if props = schema.properties
          !props.empty?
        else
          false
        end
      end

      def self.semantically_meaningful?(schema : OpenAPI::OpenApiSchema?) : Bool
        return false if schema.nil?
        return true if !schema.type.nil? || !schema.ref.nil? || has_any_property?(schema) || enum?(schema)
        false
      end

      def self.format_to_type(format : String?) : String
        case format
        when "int32", "int64", "integer"
          "integer"
        when "float", "double", "decimal"
          "number"
        when "date", "date-time", "time", "duration"
          "string"
        when "uuid", "uri", "email", "password"
          "string"
        when "binary", "base64url", "byte"
          "binary"
        when "boolean"
          "boolean"
        else
          "string"
        end
      end

      def self.type_for_schema(schema : OpenAPI::OpenApiSchema) : String
        if enum?(schema)
          "enum"
        elsif array?(schema)
          "array"
        elsif object?(schema)
          "object"
        elsif referenced_schema?(schema)
          "reference"
        else
          type_or_format(schema)
        end
      end

      private def self.type_or_format(schema : OpenAPI::OpenApiSchema) : String
        case t = schema.type
        when "string"  then format_to_type(schema.format)
        when "integer" then "integer"
        when "number"  then "number"
        when "boolean" then "boolean"
        when Nil       then "string"
        else                t
        end
      end

      def self.class_name(schema : OpenAPI::OpenApiSchema) : String?
        if (name = schema_name(schema)) && !name.empty?
          name
        elsif array?(schema) && (items = schema.items)
          class_name(items)
        else
          nil
        end
      end
    end
  end
end
