module OpenapiCr
  class KiotaBuilder
    getter root_namespace : CodeDOM::CodeNamespace?
    getter models_namespace : CodeDOM::CodeNamespace?

    @client_namespace_name : String
    @models_namespace_name : String

    def initialize(@client_namespace_name : String = "ApiClient", @models_namespace_name : String = "Models")
    end

    def create_uri_space(doc : OpenAPI::OpenApiDocument) : OpenAPI::OpenApiUrlTreeNode
      OpenAPI::OpenApiUrlTreeNode.create(doc)
    end

    def create_source_model(root : OpenAPI::OpenApiUrlTreeNode) : CodeDOM::CodeNamespace
      @root_namespace = CodeDOM::CodeNamespace.init_root_namespace
      if rn = @root_namespace
        code_namespace = rn.add_namespace(@client_namespace_name)
        @models_namespace = rn.add_namespace(@models_namespace_name)
        create_request_builder_class(code_namespace, root, root)
        rn
      else
        raise "failed to initialize root namespace"
      end
    end

    private def create_request_builder_class(
      current_namespace : CodeDOM::CodeNamespace,
      current_node : OpenAPI::OpenApiUrlTreeNode,
      root_node : OpenAPI::OpenApiUrlTreeNode,
    )
      ns = current_namespace

      if current_node != root_node
        namespace_name = Extensions::OpenApiUrlTreeNodeExtensions.node_namespace_from_path(
          current_node, @client_namespace_name
        )
        unless namespace_name.empty? || namespace_name.ends_with?('.')
          ns = current_namespace.find_or_add_namespace(namespace_name)
        end
      end

      create_child_request_builders(ns, current_node, root_node)
    end

    private def create_child_request_builders(
      ns : CodeDOM::CodeNamespace,
      current_node : OpenAPI::OpenApiUrlTreeNode,
      root_node : OpenAPI::OpenApiUrlTreeNode,
    )
      current_node.children.each_value do |child|
        create_request_builder_class(ns, child, root_node)
      end
    end
  end
end
