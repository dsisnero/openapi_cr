module OpenApiGenerator
  module Extensions
    module OpenApiUrlTreeNodeExtensions
      PATH_SEPARATOR   = '\\'
      SEGMENTS_TO_SKIP = {"json", "xml", "csv", "yaml", "yml", "txt"}
      HTTP_VERBS       = %w[get post put patch delete head options trace]
      DIGIT_WORDS      = {
        '0' => "Zero", '1' => "One", '2' => "Two", '3' => "Three", '4' => "Four",
        '5' => "Five", '6' => "Six", '7' => "Seven", '8' => "Eight", '9' => "Nine",
      }

      def self.node_namespace_from_path(node : OpenAPI::OpenApiUrlTreeNode, prefix : String) : String
        namespace_from_path(node.path, prefix)
      end

      def self.namespace_from_path(path : String, prefix : String) : String
        segments = path.split(PATH_SEPARATOR, remove_empty: true)

        namespace_segments = segments.map do |segment|
          clean_segment = replace_single_parameter_by_item(segment)
          parts = clean_segment.split(/[.\$-]/)
          cleaned_parts = parts.map_with_index do |part, index|
            cleaned = cleanup_parameters_from_path(part)
            index == 0 ? cleaned : cleaned.capitalize
          end
          result = cleaned_parts.join
          result = "#{result}Escaped" if SEGMENTS_TO_SKIP.includes?(result.downcase)
          cleanup_symbol_name(result)
        end
        ns = namespace_segments.join('.')
        if ns.empty?
          prefix.empty? ? "" : "#{prefix}."
        else
          "#{prefix}#{prefix.empty? ? "" : "."}#{ns}"
        end
      end

      def self.cleanup_parameters_from_path(path_segment : String) : String
        return path_segment if path_segment.empty?

        path_segment.gsub(/=@(\w+)/, "={\\1}").gsub(/(\w+)?(=?)'?\{(\w+)\}'?,?/) do |match, regex_md|
          prefix = regex_md[1]?
          equals = regex_md[2]?
          param_name = regex_md[3]?
          next match unless param_name
          if equals && !equals.empty?
            "With#{param_name[0].upcase}#{param_name[1..]}"
          else
            pfx = prefix ? "#{prefix}" : ""
            "#{pfx}With#{param_name[0].upcase}#{param_name[1..]}"
          end
        end.gsub(")", "").gsub("(", "")
      end

      def self.replace_single_parameter_by_item(segment : String) : String
        if segment.starts_with?('{') && segment.ends_with?('}') && segment.count('{') == 1
          "item"
        else
          segment
        end
      end

      def self.get_url_template(node : OpenAPI::OpenApiUrlTreeNode, include_base_url : Bool = true) : String
        base = include_base_url ? "{+baseurl}" : ""
        raw_path = node.path.gsub('\\', '/')
        path = raw_path.starts_with?('/') ? raw_path : "/#{raw_path}"
        sanitized = sanitize_path_parameter_names(path)
        query = build_query_string(node)
        base + sanitized + query
      end

      private def self.build_query_string(node : OpenAPI::OpenApiUrlTreeNode) : String
        return "" unless node.has_operations?

        path_item = node.path_items[OpenAPI::OpenApiUrlTreeNode::DEFAULT_LABEL]?
        return "" unless path_item

        params = path_item.parameters || [] of OpenAPI::OpenApiParameter
        query_params = params.select { |parameter| parameter.in == "query" }

        if query_params.empty?
          all_params = path_item.operations.values.flat_map { |operation| operation.parameters || [] of OpenAPI::OpenApiParameter }
          query_params = all_params.select { |parameter| parameter.in == "query" }
        end

        return "" if query_params.empty?

        query_params = query_params.uniq(&.name)
        names = query_params.sort_by(&.name).map { |parameter| sanitize_parameter_name_for_url_query(parameter.name) }

        "{?#{names.join(",")}}"
      end

      private def self.sanitize_parameter_name_for_url_query(name : String) : String
        return name if name.empty?

        encoded = URI.encode_www_form(name)
        encoded = encoded.gsub("-", "%2D")
        encoded = encoded.gsub(".", "%2E")
        encoded = encoded.gsub("~", "%7E")
        encoded
      end

      private def self.sanitize_path_parameter_names(path : String) : String
        return path unless path.includes?('{')

        path.gsub(/\{([^}]+)\}/) do |_match, regex_match_data|
          sanitized = sanitize_parameter_name(regex_match_data[1])
          "{#{sanitized}}"
        end
      end

      private def self.sanitize_parameter_name(name : String) : String
        return name if name.empty?

        encoded = URI.encode_www_form(name)
        encoded = encoded.gsub("-", "%2D")
        encoded = encoded.gsub(".", "%2E")
        encoded = encoded.gsub("~", "%7E")
        encoded
      end

      # Returns the class name for the node using schema-first priority.
      # Priority: schema $ref → response schema → operation schema → path segment fallback.
      def self.get_class_name(
        node : OpenAPI::OpenApiUrlTreeNode,
        *,
        suffix : String? = nil,
        prefix : String? = nil,
        operation : OpenAPI::OpenApiOperation? = nil,
        response : OpenAPI::OpenApiResponse? = nil,
        schema : OpenAPI::OpenApiSchema? = nil,
        request_body : Bool = false,
      ) : String
        get_segment_name(node, suffix: suffix, prefix: prefix, operation: operation,
          response: response, schema: schema, request_body: request_body,
          segments_reducer: ->(segs : Array(String)) { segs.last? || "" })
      end

      # Returns navigation property name with PascalCase joining of segments.
      def self.get_navigation_property_name(
        node : OpenAPI::OpenApiUrlTreeNode,
        *,
        suffix : String? = nil,
        prefix : String? = nil,
        operation : OpenAPI::OpenApiOperation? = nil,
        response : OpenAPI::OpenApiResponse? = nil,
        schema : OpenAPI::OpenApiSchema? = nil,
        request_body : Bool = false,
      ) : String
        result = get_segment_name(node, suffix: suffix, prefix: prefix, operation: operation,
          response: response, schema: schema, request_body: request_body,
          segments_reducer: ->(segs : Array(String)) {
            segs.map_with_index { |segment, index| index == 0 ? segment : segment.capitalize }.join
          })
        if HTTP_VERBS.includes?(result.downcase)
          "#{result}Path"
        else
          result
        end
      end

      # Core method: resolves segment name with schema-first priority chain.
      # 1. schema?.class_name (from $ref)
      # 2. response's response schema class name
      # 3. operation's response/request schema class name
      # 4. Fallback: node.deduplicated_segment
      # ameba:disable Metrics/CyclomaticComplexity
      private def self.get_segment_name(
        node : OpenAPI::OpenApiUrlTreeNode,
        *,
        suffix : String?,
        prefix : String?,
        operation : OpenAPI::OpenApiOperation?,
        response : OpenAPI::OpenApiResponse?,
        schema : OpenAPI::OpenApiSchema?,
        request_body : Bool,
        segments_reducer : Proc(Array(String), String),
      ) : String
        reference_name = schema.try { |schema_item| OpenApiSchemaExtensions.class_name(schema_item) }

        raw_class_name = if reference_name && !reference_name.empty?
                           reference_name
                         elsif !request_body && response
                           resp_schema = response_schema_from_response(response)
                           if resp_schema && (rcn = OpenApiSchemaExtensions.class_name(resp_schema)) && !rcn.empty?
                             rcn
                           end
                         elsif operation
                           op_schema = request_body ? request_schema_from_operation(operation) : response_schema_from_operation(operation)
                           if op_schema && (ocn = OpenApiSchemaExtensions.class_name(op_schema)) && !ocn.empty?
                             ocn
                           end
                         end

        if raw_class_name.nil? || raw_class_name.empty?
          dedup = node.deduplicated_segment
          if dedup == PATH_SEPARATOR.to_s || dedup.empty?
            raw_class_name = ""
          elsif dedup.starts_with?('{') && dedup.ends_with?('}')
            inner = cleanup_parameters_from_path(dedup[1..-2])
            raw_class_name = inner.empty? ? inner : inner[0].downcase + inner[1..]
          else
            raw_class_name = cleanup_parameters_from_path(dedup)
          end
        end

        class_name_segments = raw_class_name.try(&.split('.').reject(&.empty?)) || [] of String

        result = "#{prefix || ""}#{segments_reducer.call(class_name_segments)}#{suffix || ""}"
        cleanup_symbol_name(result)
      end

      private def self.response_schema_from_response(response : OpenAPI::OpenApiResponse) : OpenAPI::OpenApiSchema?
        if schema = response.schema
          return schema
        end
        if (content = response.content) && (media = content["application/json"]?)
          media.schema
        end
      end

      private def self.response_schema_from_operation(operation : OpenAPI::OpenApiOperation) : OpenAPI::OpenApiSchema?
        return nil unless responses = operation.responses
        %w[200 201 2XX].each do |code|
          if resp = responses[code]?
            return response_schema_from_response(resp)
          end
        end
        responses.each do |response_code, response_item|
          if response_code.starts_with?('2')
            return response_schema_from_response(response_item)
          end
        end
        nil
      end

      private def self.request_schema_from_operation(operation : OpenAPI::OpenApiOperation) : OpenAPI::OpenApiSchema?
        if (body = operation.request_body) && (content = body.content) && (media = content["application/json"]?)
          media.schema
        end
      end

      def self.sanitize_parameter_name_for_code_symbols(original : String) : String
        return original if original.empty?

        clean = original.gsub("$", "")
        return clean if clean.empty?

        parts = clean.split(/[\-.\~]/)
        return clean if parts.size == 1

        parts.first + parts[1..].map(&.capitalize).join
      end

      # Faithful port of Kiota's StringExtensions.CleanupSymbolName. URL-tree
      # names can contain OData function arguments such as `userId='@userId'`;
      # those characters are valid in paths but not Crystal identifiers.
      def self.cleanup_symbol_name(original : String) : String
        return "" if original.empty?

        normalized = original
        normalized = "minus_#{normalized[1..]}" if normalized.starts_with?('-')
        normalized = normalized.gsub('+', "_plus_")
        normalized = normalized.lstrip('_')

        cleaned = String.build do |builder|
          index = 0
          while index < normalized.size
            current = normalized[index]
            if invalid_symbol?(current)
              following = normalized[index + 1]?
              if following && symbol_character?(following)
                builder << following.upcase
                index += 2
              else
                index += 1
              end
            else
              builder << current
              index += 1
            end
          end
        end

        cleaned = spell_leading_digits(cleaned)
        cleaned = cleaned[0...-1] if cleaned.ends_with?("minus_")
        cleaned = cleaned[1..] if cleaned.starts_with?("_plus")
        cleaned = cleaned[0...-1] if cleaned.ends_with?("plus_")
        cleaned
      end

      private def self.invalid_symbol?(character : Char) : Bool
        %({'" !#$%&'()*,./:;<=>?@[\\]^`’{}|~-}).includes?(character)
      end

      private def self.symbol_character?(character : Char) : Bool
        character.alphanumeric? || character == '_'
      end

      private def self.spell_leading_digits(value : String) : String
        first_non_digit = 0
        while first_non_digit < value.size && value[first_non_digit].ascii_number?
          first_non_digit += 1
        end
        return value if first_non_digit.zero?

        words = String.build do |builder|
          value[0...first_non_digit].each_char do |digit|
            builder << DIGIT_WORDS[digit]
          end
        end
        "#{words}#{value[first_non_digit..]}"
      end
    end
  end
end
