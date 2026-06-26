module OpenApiGenerator
  module PathSegmenters
    # Crystal path segmenter, ported from Kiota's RubyPathSegmenter.
    #
    # On-disk file/directory casing is a PathSegmenter concern in Kiota
    # (distinct from in-code symbol names, which the Refiner handles). For
    # Crystal — like Ruby — files and directories use snake_case and the
    # `.cr` suffix. The client namespace is stripped from paths by
    # CommonPathSegmenter#get_path, so the root client file lands at the
    # output root and sub-namespaces (models/, users/, ...) sit beside it.
    class CrystalPathSegmenter < CommonPathSegmenter
      def file_suffix : String
        ".cr"
      end

      def normalize_namespace_segment(segment_name : String) : String
        to_snake_case(segment_name)
      end

      def normalize_file_name(current_element : CodeDOM::CodeElement) : String
        last_segment = current_element.name.split('.').last? || ""
        to_snake_case(last_segment)
      end

      # Faithful port of Kiota.Builder Extensions::StringExtensions.ToSnakeCase.
      private def to_snake_case(name : String, separator : Char = '_') : String
        return "" if name.empty?
        if idx = name.index('<')
          name = name[0...idx]
        end
        return "" if name.empty?

        String.build do |str|
          str << name[0].downcase
          i = 1
          while i < name.size
            current = name[i]
            if current == '-'
              nxt = name[i + 1]?
              str << separator if nxt.nil? || !nxt.uppercase?
            elsif current.uppercase?
              str << separator if name[i - 1] != '_'
              str << current.downcase
            else
              str << current
            end
            i += 1
          end
        end
      end
    end
  end
end
