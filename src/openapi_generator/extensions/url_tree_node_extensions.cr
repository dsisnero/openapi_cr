module OpenapiGenerator
  module Extensions
    module OpenApiUrlTreeNodeExtensions
      PATH_SEPARATOR   = '\\'
      SEGMENTS_TO_SKIP = {"json", "xml", "csv", "yaml", "yml", "txt"}

      def self.node_namespace_from_path(node : OpenAPI::OpenApiUrlTreeNode, prefix : String) : String
        namespace_from_path(node.path, prefix)
      end

      def self.namespace_from_path(path : String, prefix : String) : String
        segments = path.split(PATH_SEPARATOR, remove_empty: true)

        namespace_segments = segments.map do |seg|
          clean_segment = replace_single_parameter_by_item(seg)
          parts = clean_segment.split(/[.\$-]/)
          cleaned_parts = parts.map_with_index do |part, idx|
            cleaned = cleanup_parameters_from_path(part)
            idx == 0 ? cleaned : cleaned.capitalize
          end
          result = cleaned_parts.join
          result = "#{result}Escaped" if SEGMENTS_TO_SKIP.includes?(result.downcase)
          result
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

        cleaned = path_segment
          .gsub(/\w+='?\{(\w+)\}'?,?/) { |match|
            m = match.match(/(\w+)?='?\{(\w+)\}'?/)
            if m && m[1]?
              "With#{m[1].capitalize}"
            else
              "With#{(m && m[2]) ? m[2].capitalize : ""}"
            end
          }
          .gsub(/\{(\w+)\}/) { |match|
            m = match.match(/\{(\w+)\}/)
            "With#{(m && m[1]) ? m[1].capitalize : ""}"
          }
          .gsub(")", "")
          .gsub("(", "")

        cleaned
      end

      def self.replace_single_parameter_by_item(segment : String) : String
        if segment.starts_with?('{') && segment.ends_with?('}') && segment.count('{') == 1
          "item"
        else
          segment
        end
      end
    end
  end
end
