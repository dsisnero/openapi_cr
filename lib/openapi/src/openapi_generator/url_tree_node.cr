module OpenApiGenerator
  module OpenAPI
    class OpenApiUrlTreeNode
      DEFAULT_LABEL  = "default"
      PATH_SEPARATOR = '\\'

      property path : String
      property segment : String
      property path_items : Hash(String, OpenApiPathItem)
      property children : Hash(String, OpenApiUrlTreeNode)
      property additional_data : Hash(String, JSON::Any)
      @is_parameter : Bool = false

      def initialize(@path : String = "", @segment : String = "")
        @path_items = {} of String => OpenApiPathItem
        @children = {} of String => OpenApiUrlTreeNode
        @additional_data = {} of String => JSON::Any
      end

      def parameter? : Bool
        @is_parameter
      end

      def parameter=(value : Bool)
        @is_parameter = value
      end

      def self.create(document : OpenApiDocument, label : String = DEFAULT_LABEL) : OpenApiUrlTreeNode
        root = OpenApiUrlTreeNode.new(path: PATH_SEPARATOR.to_s, segment: PATH_SEPARATOR.to_s)

        if paths = document.paths
          paths.each do |raw_path, path_item|
            tree_path = raw_path.gsub('/', PATH_SEPARATOR)
            segments = tree_path.split(PATH_SEPARATOR, remove_empty: true)
            segments.unshift("/") unless tree_path.starts_with?(PATH_SEPARATOR)

            current_node = root
            segments.each do |seg|
              child = current_node.children.fetch(seg, nil)
              unless child
                current_path = current_node.path == PATH_SEPARATOR.to_s ? seg : "#{current_node.path}#{PATH_SEPARATOR}#{seg}"
                child = OpenApiUrlTreeNode.new(path: current_path, segment: seg)
                current_node.children[seg] = child
              end
              current_node = child

              param_match = seg.match(/\{([^}]+)\}/)
              if param_match
                current_node.parameter = true
              end
            end

            current_node.path_items[label] = path_item
          end
        end

        root
      end

      def has_operations?(label : String = DEFAULT_LABEL) : Bool
        if item = path_items[label]?
          !item.operations.empty?
        else
          false
        end
      end

      def single_simple_parameter? : Bool
        return false if segment.empty?
        seg = segment.gsub(/\{[^}]+\}\.(?:json|yaml|yml|csv|txt)$/, "")
        seg.starts_with?('{') && seg.ends_with?('}') && seg.count('{') == 1
      end

      def item_subnamespace? : Bool
        single_simple_parameter?
      end

      def deduplicated_segment : String
        if dedup = additional_data["x-ms-kiota-deduplicatedSegment"]?
          dedup.to_s
        else
          segment
        end
      end

      def to_s(max_depth : Int32 = -1) : String
        String.build do |io|
          write_tree(io, "", max_depth)
        end
      end

      def write_tree(io : IO, prefix : String, max_depth : Int32, current_depth : Int32 = 0)
        return if max_depth >= 0 && current_depth > max_depth

        seg = deduplicated_segment
        label = if seg == PATH_SEPARATOR.to_s
                  "/"
                else
                  seg
                end

        io << prefix << label

        if has_operations?
          methods = path_items["default"]?.try(&.operations.keys) || [] of String
          unless methods.empty?
            io << "  [" << methods.join(", ") << "]"
          end
        end

        io << '\n'

        child_prefix = prefix + "  "
        children.each_value do |child|
          child.write_tree(io, child_prefix, max_depth, current_depth + 1)
        end
      end
    end
  end
end
