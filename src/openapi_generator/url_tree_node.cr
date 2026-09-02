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

        merge_index_nodes_at_same_level(root)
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

      # Kiota combines sibling path-parameter nodes so API descriptions that use
      # different names for the same resource identifier retain one navigable
      # request-builder path (for example {owner} and {org} under /repos).
      private def self.merge_index_nodes_at_same_level(node : OpenApiUrlTreeNode) : Nil
        index_nodes = node.children.select { |_, child| child.single_simple_parameter? }
          .to_a.sort_by { |key, _| key.downcase }

        if index_nodes.size > 1
          original_key, destination = index_nodes.first
          node.children.delete(original_key)

          old_name = destination.segment[1...-1]
          canonical_name = if old_name.downcase.ends_with?("-id")
                             old_name
                           elsif old_name.downcase.ends_with?("id")
                             "#{old_name[0...-2]}-id"
                           else
                             "#{old_name}-id"
                           end
          canonical_segment = "{#{canonical_name}}"
          segment_index = destination.path.split(PATH_SEPARATOR, remove_empty: true).index(destination.segment)

          destination.path = destination.path.gsub(original_key, canonical_segment)
          destination.additional_data["x-ms-kiota-deduplicatedSegment"] = JSON::Any.new(canonical_segment)
          node.children[canonical_segment] = destination
          copy_node_into_other_node(destination, destination, original_key, canonical_segment)

          index_nodes[1..].each do |source_key, source|
            node.children.delete(source_key)
            copy_node_into_other_node(source, destination, source_key, canonical_segment)
          end

          replace_parameter_in_child_paths(destination, segment_index, canonical_segment)
        end

        node.children.each_value { |child| merge_index_nodes_at_same_level(child) }
      end

      private def self.replace_parameter_in_child_paths(
        node : OpenApiUrlTreeNode,
        parameter_index : Int32?,
        new_parameter_name : String,
      ) : Nil
        return unless parameter_index

        node.children.each_value do |child|
          segments = child.path.split(PATH_SEPARATOR, remove_empty: true)
          if segments.size > parameter_index
            old_segment = segments[parameter_index]
            segments[parameter_index] = new_parameter_name
            child.path = segments.join(PATH_SEPARATOR)
            rename_path_parameter(child, old_segment, new_parameter_name)
          end
          replace_parameter_in_child_paths(child, parameter_index, new_parameter_name)
        end
      end

      private def self.copy_node_into_other_node(
        source : OpenApiUrlTreeNode,
        destination : OpenApiUrlTreeNode,
        parameter_name_to_replace : String,
        parameter_name_replacement : String,
      ) : Nil
        rename_path_parameters_recursively(source, parameter_name_to_replace, parameter_name_replacement)
        source.children.each do |child_key, child|
          child.path = child.path.gsub(parameter_name_to_replace, parameter_name_replacement)
          if existing = destination.children[child_key]?
            copy_node_into_other_node(child, existing, parameter_name_to_replace, parameter_name_replacement)
          else
            destination.children[child_key] = child
          end
        end

        return if source == destination

        source.path_items.each do |label, path_item|
          if existing = destination.path_items[label]?
            path_item.operations.each { |verb, operation| existing.operations[verb] = operation unless existing.operations.has_key?(verb) }
            if parameters = path_item.parameters
              existing_parameters = existing.parameters || [] of OpenApiParameter
              existing_parameters.concat(parameters)
              existing.parameters = existing_parameters
            end
          else
            destination.path_items[label] = path_item
          end
        end
      end

      private def self.rename_path_parameter(node : OpenApiUrlTreeNode, old_segment : String, new_segment : String) : Nil
        old_name = old_segment.gsub(/\A\{|\}\z/, "")
        new_name = new_segment.gsub(/\A\{|\}\z/, "")
        node.path_items.each_value do |path_item|
          rename_path_parameter(path_item.parameters, old_name, new_name)
          path_item.operations.each_value do |operation|
            rename_path_parameter(operation.parameters, old_name, new_name)
          end
        end
      end

      private def self.rename_path_parameters_recursively(
        node : OpenApiUrlTreeNode,
        old_segment : String,
        new_segment : String,
      ) : Nil
        rename_path_parameter(node, old_segment, new_segment)
        node.children.each_value do |child|
          rename_path_parameters_recursively(child, old_segment, new_segment)
        end
      end

      private def self.rename_path_parameter(parameters : Array(OpenApiParameter)?, old_name : String, new_name : String) : Nil
        parameters.try do |items|
          items.each do |parameter|
            parameter.name = new_name if parameter.in == "path" && parameter.name == old_name
          end
        end
      end
    end
  end
end
