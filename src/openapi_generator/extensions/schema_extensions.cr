module OpenApiGenerator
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
        return true if schema.any_of || schema.one_of || schema.all_of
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

      def self.inclusive_union?(schema : OpenAPI::OpenApiSchema?) : Bool
        inclusive_union?(schema, 1_u32)
      end

      def self.inclusive_union?(schema : OpenAPI::OpenApiSchema?, exclusive_minimum_number_of_entries : UInt32) : Bool
        return false if schema.nil?
        if any_of = schema.any_of
          any_of.count { |x| semantically_meaningful?(x) } > exclusive_minimum_number_of_entries
        else
          false
        end
      end

      def self.exclusive_union?(schema : OpenAPI::OpenApiSchema?) : Bool
        exclusive_union?(schema, 1_u32)
      end

      def self.exclusive_union?(schema : OpenAPI::OpenApiSchema?, exclusive_minimum_number_of_entries : UInt32) : Bool
        return false if schema.nil?
        if one_of = schema.one_of
          one_of.count { |x| semantically_meaningful?(x) } > exclusive_minimum_number_of_entries
        else
          false
        end
      end

      # ameba:disable Metrics/CyclomaticComplexity
      def self.odata_primitive_type?(schema : OpenAPI::OpenApiSchema?) : Bool
        return false if schema.nil?
        one_of = schema.one_of
        any_of = schema.any_of

        if one_of && one_of.size == 3 && exclusive_union?(schema, 0_u32)
          return true if one_of.count(&.enum?) == 1 &&
                         one_of.count { |x| odata_numeric_type?(x) } == 1 &&
                         one_of.count { |x| string_type?(x) } == 2
        end

        if any_of && any_of.size == 3 && inclusive_union?(schema, 0_u32)
          return true if any_of.count(&.enum?) == 1 &&
                         any_of.count { |x| odata_numeric_type?(x) } == 1 &&
                         any_of.count { |x| string_type?(x) } == 2
        end

        odata_primitive_type_backward_compatible?(schema)
      end

      # ameba:disable Metrics/CyclomaticComplexity
      private def self.odata_primitive_type_backward_compatible?(schema : OpenAPI::OpenApiSchema?) : Bool
        return false if schema.nil?
        one_of = schema.one_of
        any_of = schema.any_of

        if one_of && one_of.size == 3 && exclusive_union?(schema, 0_u32)
          return true if one_of.count(&.enum?) == 1 &&
                         one_of.count { |x| odata_numeric_type?(x) } == 1 &&
                         one_of.count { |x| string_type?(x) } == 1
        end

        if any_of && any_of.size == 3 && inclusive_union?(schema, 0_u32)
          return true if any_of.count(&.enum?) == 1 &&
                         any_of.count { |x| odata_numeric_type?(x) } == 1 &&
                         any_of.count { |x| string_type?(x) } == 1
        end

        false
      end

      private def self.odata_numeric_type?(schema : OpenAPI::OpenApiSchema?) : Bool
        return false if schema.nil?
        t = schema.type
        t == "number" || t == "integer"
      end

      private def self.string_type?(schema : OpenAPI::OpenApiSchema?) : Bool
        return false if schema.nil?
        schema.type == "string"
      end

      # ameba:disable Metrics/CyclomaticComplexity
      def self.get_primitive_type(schema : OpenAPI::OpenApiSchema?, format : String?) : CodeDOM::CodeType?
        return nil if schema.nil?
        type_set = schema.type_values.reject { |value| value == "null" }.to_set
        format_down = format.try(&.downcase) || ""
        if NUMERIC_FORMATS.includes?(format_down) &&
           type_set.includes?("string") &&
           (type_set.includes?("integer") || type_set.includes?("number"))
          type_set.delete("string")
          type_set.delete("number") if type_set.includes?("integer")
        end
        return nil if type_set.size > 1
        type_name = type_set.first?

        return CodeDOM::CodeType.new(name: "base64") if format_down == "byte"
        return CodeDOM::CodeType.new(name: "binary") if format_down == "binary"

        if type_name.nil? || type_name == "string"
          case format_down
          when "base64url" then return CodeDOM::CodeType.new(name: "base64url")
          when "uuid"      then return CodeDOM::CodeType.new(name: "Guid")
          when "duration"  then return CodeDOM::CodeType.new(name: "TimeSpan")
          when "time"      then return CodeDOM::CodeType.new(name: "TimeOnly")
          when "date"      then return CodeDOM::CodeType.new(name: "DateOnly")
          when "date-time" then return CodeDOM::CodeType.new(name: "DateTimeOffset")
          end
          return CodeDOM::CodeType.new(name: "string") if type_name == "string"
        end

        if type_name.nil? || type_name == "number" || type_name == "integer"
          case format_down
          when "double", "float", "decimal"
            return CodeDOM::CodeType.new(name: format_down) if type_name == "number" || type_name.nil?
          when "int8"
            return CodeDOM::CodeType.new(name: "sbyte")
          when "uint8"
            return CodeDOM::CodeType.new(name: "byte")
          when "int64"
            return CodeDOM::CodeType.new(name: "int64")
          when "int16", "int32"
            return CodeDOM::CodeType.new(name: "integer")
          end
        end

        case type_name
        when "number"  then CodeDOM::CodeType.new(name: "double")
        when "integer" then CodeDOM::CodeType.new(name: "integer")
        when "boolean" then CodeDOM::CodeType.new(name: "boolean")
        else                nil
        end
      end

      NUMERIC_FORMATS = Set{"int8", "uint8", "int16", "uint16", "int32", "int64", "float", "double", "decimal"}
    end
  end
end
