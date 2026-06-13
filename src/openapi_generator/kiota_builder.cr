module OpenapiGenerator
  class KiotaBuilder
    getter root_namespace : CodeDOM::CodeNamespace?
    getter models_namespace : CodeDOM::CodeNamespace?

    REQUEST_BUILDER_SUFFIX      = "RequestBuilder"
    ITEM_REQUEST_BUILDER_SUFFIX = "ItemRequestBuilder"

    @client_namespace_name : String
    @models_namespace_name : String
    @doc : OpenAPI::OpenApiDocument?
    @class_map : Hash(String, CodeDOM::CodeClass)

    def initialize(@client_namespace_name : String = "ApiClient", @models_namespace_name : String = "Models")
      @class_map = {} of String => CodeDOM::CodeClass
    end

    def create_uri_space(doc : OpenAPI::OpenApiDocument) : OpenAPI::OpenApiUrlTreeNode
      @doc = doc
      OpenAPI::OpenApiUrlTreeNode.create(doc)
    end

    def create_source_model(root : OpenAPI::OpenApiUrlTreeNode) : CodeDOM::CodeNamespace
      @root_namespace = CodeDOM::CodeNamespace.init_root_namespace
      if rn = @root_namespace
        code_namespace = rn.add_namespace(@client_namespace_name)
        @models_namespace = rn.add_namespace(@models_namespace_name)
        create_request_builder_class(code_namespace, root, root)
        create_models_from_components
        rn
      else
        raise "failed to initialize root namespace"
      end
    end

    private def create_models_from_components
      return unless (doc = @doc) && (mn = @models_namespace)

      if components = doc.components
        if schemas = components.schemas
          schemas.each do |schema_name, schema|
            class_name = to_pascal_case(schema_name)
            create_model_class(mn, schema, class_name)
          end
        end
      elsif definitions = doc.definitions
        definitions.each do |schema_name, schema|
          class_name = to_pascal_case(schema_name)
          create_model_class(mn, schema, class_name)
        end
      end
    end

    private def create_request_builder_class(
      current_namespace : CodeDOM::CodeNamespace,
      current_node : OpenAPI::OpenApiUrlTreeNode,
      root_node : OpenAPI::OpenApiUrlTreeNode,
    )
      is_root = current_node == root_node
      ns = current_namespace

      unless is_root
        namespace_name = Extensions::OpenApiUrlTreeNodeExtensions.node_namespace_from_path(
          current_node, @client_namespace_name
        )
        unless namespace_name.empty? || namespace_name.ends_with?('.')
          ns = current_namespace.find_or_add_namespace(namespace_name)
        end
      end

      class_name = if is_root
                     @client_namespace_name
                   elsif current_node.item_subnamespace?
                     "#{node_navigation_name(current_node)}#{ITEM_REQUEST_BUILDER_SUFFIX}"
                   else
                     "#{node_navigation_name(current_node)}#{REQUEST_BUILDER_SUFFIX}"
                   end

      code_class = CodeDOM::CodeClass.new(name: class_name)
      code_class.kind = CodeDOM::CodeClassKind::RequestBuilder
      ns.add_class(code_class)

      @class_map[current_node.path] = code_class

      current_node.children.each_value do |child|
        if child.single_simple_parameter?
          create_indexer_for_child(code_class, child, current_node)
        else
          create_property_for_child(code_class, child)
        end
      end

      create_operation_methods(code_class, current_node)

      current_node.children.each_value do |child|
        child_ns_name = Extensions::OpenApiUrlTreeNodeExtensions.node_namespace_from_path(
          child, @client_namespace_name
        )
        child_ns = if child_ns_name.empty? || child_ns_name.ends_with?('.')
                     current_namespace
                   else
                     current_namespace.find_or_add_namespace(child_ns_name)
                   end
        create_request_builder_class(child_ns, child, root_node)
      end
    end

    private def create_indexer_for_child(
      parent_class : CodeDOM::CodeClass,
      child_node : OpenAPI::OpenApiUrlTreeNode,
      parent_node : OpenAPI::OpenApiUrlTreeNode,
    )
      indexer = CodeDOM::CodeIndexer.new(name: "#{node_navigation_name(child_node)}-indexer")
      param = CodeDOM::CodeParameter.new(name: "requestAdapter")
      indexer.index_parameter = param

      child_nav_name = if child_node.item_subnamespace?
                         "#{node_navigation_name(child_node)}#{ITEM_REQUEST_BUILDER_SUFFIX}"
                       else
                         "#{node_navigation_name(child_node)}#{REQUEST_BUILDER_SUFFIX}"
                       end
      return_type = CodeDOM::CodeType.new(name: child_nav_name)
      indexer.return_type = return_type

      parent_class.add_child_element(indexer)
    end

    private def create_property_for_child(
      parent_class : CodeDOM::CodeClass,
      child_node : OpenAPI::OpenApiUrlTreeNode,
    )
      prop_name = node_navigation_name(child_node)
      prop_type_name = if child_node.item_subnamespace?
                         "#{prop_name}#{ITEM_REQUEST_BUILDER_SUFFIX}"
                       else
                         "#{prop_name}#{REQUEST_BUILDER_SUFFIX}"
                       end

      prop = CodeDOM::CodeProperty.new(name: prop_name)
      prop.kind = CodeDOM::CodePropertyKind::RequestBuilder
      ct = CodeDOM::CodeType.new(name: prop_type_name)
      prop.type = ct
      parent_class.add_property(prop)
    end

    private def create_operation_methods(
      parent_class : CodeDOM::CodeClass,
      current_node : OpenAPI::OpenApiUrlTreeNode,
    )
      label = OpenAPI::OpenApiUrlTreeNode::DEFAULT_LABEL
      return unless current_node.has_operations?(label)

      path_item = current_node.path_items[label]?
      return unless path_item

      path_item.operations.each do |http_method, operation|
        code_method = create_single_operation_method(http_method, operation)
        parent_class.add_method(code_method)
      end
    end

    private def create_single_operation_method(
      http_method : String,
      operation : OpenAPI::OpenApiOperation,
    ) : CodeDOM::CodeMethod
      code_method = CodeDOM::CodeMethod.new(name: http_method.downcase.capitalize)
      code_method.kind = method_kind_for_http_method(http_method)
      code_method.http_method = http_method_enum(http_method)

      if summary = operation.summary
        code_method.documentation.description_template = summary
      end

      response_schema = Extensions::OpenApiOperationExtensions.response_schema(operation)
      if response_schema
        code_method.return_type = resolve_type_for_schema(response_schema)
      end

      code_method
    end

    private def method_kind_for_http_method(http_method : String) : CodeDOM::CodeMethodKind
      case http_method
      when "GET", "DELETE", "HEAD"
        CodeDOM::CodeMethodKind::RequestExecutor
      else
        CodeDOM::CodeMethodKind::RequestGenerator
      end
    end

    private def http_method_enum(http_method : String) : CodeDOM::HttpMethod
      case http_method
      when "GET"     then CodeDOM::HttpMethod::Get
      when "POST"    then CodeDOM::HttpMethod::Post
      when "PUT"     then CodeDOM::HttpMethod::Put
      when "PATCH"   then CodeDOM::HttpMethod::Patch
      when "DELETE"  then CodeDOM::HttpMethod::Delete
      when "OPTIONS" then CodeDOM::HttpMethod::Options
      when "HEAD"    then CodeDOM::HttpMethod::Head
      when "TRACE"   then CodeDOM::HttpMethod::Trace
      else                CodeDOM::HttpMethod::Get
      end
    end

    private def node_navigation_name(node : OpenAPI::OpenApiUrlTreeNode) : String
      segment = node.deduplicated_segment
      if segment.starts_with?('{') && segment.ends_with?('}')
        inner = segment[1..-2]
        Extensions::OpenApiUrlTreeNodeExtensions.cleanup_parameters_from_path(inner)
      else
        segment.capitalize
      end
    end

    def create_model_class(
      ns : CodeDOM::CodeNamespace,
      schema : OpenAPI::OpenApiSchema,
      class_name : String,
    ) : CodeDOM::CodeClass
      klass = CodeDOM::CodeClass.new(name: class_name)
      klass.kind = CodeDOM::CodeClassKind::Model

      if (disc = schema.discriminator) && (pn = disc.property_name)
        klass.discriminator_property_name = pn
        if mapping = disc.mapping
          mapping.each do |key, ref|
            class_ref = ref.split('/').last
            klass.discriminator_mapping[key] = class_ref
          end
        end
      end

      required_names = schema.required ? schema.required.not_nil!.to_set : Set(String).new
      if props = schema.properties
        props.each do |prop_name, prop_schema|
          create_property_for_schema(klass, prop_name, prop_schema, required: required_names.includes?(prop_name))
        end
      end
      ns.add_class(klass)
      klass
    end

    private def create_property_for_schema(
      parent_class : CodeDOM::CodeClass,
      property_name : String,
      schema : OpenAPI::OpenApiSchema,
      *,
      required : Bool = false,
    )
      prop = CodeDOM::CodeProperty.new(name: property_name)
      prop.kind = CodeDOM::CodePropertyKind::Custom
      prop.type = resolve_type_for_schema(schema)
      prop.required = required
      if desc = schema.description
        prop.documentation.description_template = desc
      end
      parent_class.add_property(prop)
      prop
    end

    private def resolve_type_for_schema(schema : OpenAPI::OpenApiSchema) : CodeDOM::CodeType?
      if name = Extensions::OpenApiSchemaExtensions.class_name(schema)
        ct = CodeDOM::CodeType.new(name: name)
        ct
      elsif Extensions::OpenApiSchemaExtensions.enum?(schema)
        CodeDOM::CodeType.new(name: "string")
      elsif Extensions::OpenApiSchemaExtensions.array?(schema)
        ct = CodeDOM::CodeType.new(name: "array")
        ct.collection_kind = CodeDOM::CodeTypeCollectionKind::Array
        ct
      elsif Extensions::OpenApiSchemaExtensions.object?(schema)
        CodeDOM::CodeType.new(name: "object")
      else
        type_name = Extensions::OpenApiSchemaExtensions.type_for_schema(schema)
        CodeDOM::CodeType.new(name: type_name)
      end
    end

    private def to_pascal_case(name : String) : String
      name.split(/[_\-.]+/).map { |part| part[0].upcase + part[1..] }.join
    end
  end
end
