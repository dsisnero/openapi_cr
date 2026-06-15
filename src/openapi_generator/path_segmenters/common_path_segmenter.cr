require "file_utils"

module OpenApiGenerator
  module PathSegmenters
    abstract class CommonPathSegmenter
      include IPathSegmenter

      getter client_namespace_name : String
      getter root_path : String

      abstract def file_suffix : String
      abstract def normalize_namespace_segment(segment_name : String) : String
      abstract def normalize_file_name(current_element : CodeDOM::CodeElement) : String

      def initialize(@root_path : String, @client_namespace_name : String)
        raise ArgumentError.new("root_path cannot be empty") if root_path.empty?
        raise ArgumentError.new("client_namespace_name cannot be empty") if client_namespace_name.empty?
        @root_path = @root_path.gsub('/', File::SEPARATOR)
      end

      def normalize_path(full_path : String) : String
        full_path
      end

      def get_path(
        current_namespace : CodeDOM::CodeNamespace,
        current_element : CodeDOM::CodeElement,
        should_normalize_path : Bool = true,
      ) : String
        file_name = normalize_file_name(current_element)
        ns_segments = current_namespace.name
          .sub(@client_namespace_name, "")
          .lstrip('.')
          .split('.')
          .reject(&.empty?)
          .map { |seg| normalize_namespace_segment(seg) }

        ns_path = ns_segments.empty? ? "" : File.join(ns_segments)
        target_path = File.join(@root_path, ns_path, "#{file_name}#{file_suffix}")
        target_path = normalize_path(target_path) if should_normalize_path

        begin
          if dir = File.dirname(target_path)
            Dir.mkdir_p(dir) unless dir.empty?
          end
        rescue
        end

        target_path
      end
    end
  end
end
