module OpenapiCr
  class KiotaBuilder
    getter root_namespace : CodeDOM::CodeNamespace?
    getter models_namespace : CodeDOM::CodeNamespace?

    @client_namespace_name : String
    @models_namespace_name : String
    @doc : OpenAPI::OpenApiDocument?

    def initialize(@client_namespace_name : String = "ApiClient", @models_namespace_name : String = "Models")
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
            create_model_class(mn, schema, schema_name)
          end
        end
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

    def create_model_class(
      ns : CodeDOM::CodeNamespace,
      schema : OpenAPI::OpenApiSchema,
      class_name : String,
    ) : CodeDOM::CodeClass
      klass = CodeDOM::CodeClass.new(name: class_name)
      klass.kind = CodeDOM::CodeClassKind::Model

      if props = schema.properties
        props.each do |prop_name, prop_schema|
          create_property_for_schema(klass, prop_name, prop_schema)
        end
      end

      ns.add_class(klass)
      klass
    end

    private def create_property_for_schema(
      parent_class : CodeDOM::CodeClass,
      property_name : String,
      schema : OpenAPI::OpenApiSchema,
    )
      prop = CodeDOM::CodeProperty.new(name: property_name)
      prop.kind = CodeDOM::CodePropertyKind::Custom
      prop.type = resolve_type_for_schema(schema)
      if desc = schema.description
        prop.documentation.description_template = desc
      end
      parent_class.add_property(prop)
      prop
    end

    private def resolve_type_for_schema(schema : OpenAPI::OpenApiSchema) : CodeDOM::CodeType?
      if name = Extensions::OpenApiSchemaExtensions.class_name(schema)
        ct = CodeDOM::CodeType.new(name: name)
        ct.type_definition = find_type_definition(name)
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

    private def find_type_definition(name : String) : CodeDOM::CodeElement?
      nil
    end
  end
end
