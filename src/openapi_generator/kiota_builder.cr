require "tracing"
require "digest/sha256"

module OpenApiGenerator
  class KiotaBuilder
    getter root_namespace : CodeDOM::CodeNamespace?
    getter models_namespace : CodeDOM::CodeNamespace?

    REQUEST_BUILDER_SUFFIX         = "RequestBuilder"
    ITEM_REQUEST_BUILDER_SUFFIX    = "ItemRequestBuilder"
    PRIMITIVE_TYPES                = Set{"string", "integer", "number", "boolean", "binary"}
    MAX_COMPOSED_CLASS_NAME_LENGTH = 100

    @client_namespace_name : String
    @models_namespace_name : String
    @doc : OpenAPI::OpenApiDocument?
    @class_map : Hash(String, CodeDOM::CodeClass)
    @component_schemas : Hash(String, OpenAPI::OpenApiSchema)
    @component_schemas_by_class_name : Hash(String, OpenAPI::OpenApiSchema)
    @derived_schema_names : Hash(String, Array(String))
    # Kiota keeps its declarations in indexed namespaces. Keep the equivalent
    # index here: repeatedly scanning the Models namespace turns a reachable
    # Graph model closure into quadratic work as declarations accumulate.
    @model_definitions : Hash(String, CodeDOM::CodeElement)
    @model_creation_depth : Int32
    @materialized_component_names : Set(String)
    @models_being_materialized : Set(String)
    @webhook_models : Set(String)
    @multipart_properties_models : Set(String)
    @structured_mime_types : StructuredMimeTypes

    def initialize(@client_namespace_name : String = "ApiClient", @models_namespace_name : String = "Models",
                   structured_mime_types : Array(String) = ["application/json", "text/plain", "application/x-www-form-urlencoded", "multipart/form-data"])
      @structured_mime_types = StructuredMimeTypes.new(structured_mime_types)
      @class_map = {} of String => CodeDOM::CodeClass
      @component_schemas = {} of String => OpenAPI::OpenApiSchema
      @component_schemas_by_class_name = {} of String => OpenAPI::OpenApiSchema
      @derived_schema_names = Hash(String, Array(String)).new { |hash, key| hash[key] = [] of String }
      @model_definitions = {} of String => CodeDOM::CodeElement
      @model_creation_depth = 0
      @materialized_component_names = Set(String).new
      @models_being_materialized = Set(String).new
      @webhook_models = Set(String).new
      @multipart_properties_models = Set(String).new
    end

    def create_uri_space(doc : OpenAPI::OpenApiDocument) : OpenAPI::OpenApiUrlTreeNode
      @doc = doc
      @api_root_url = doc.base_url
      doc.resolve_component_parameter_references!
      OpenAPI::OpenApiUrlTreeNode.create(doc)
    end

    @api_root_url : String? = nil

    # ameba:disable Metrics/CyclomaticComplexity
    def filter_paths(doc : OpenAPI::OpenApiDocument, *, include_patterns : Array(String) = [] of String, exclude_patterns : Array(String) = [] of String) : Nil
      return unless paths = doc.paths
      return if include_patterns.empty? && exclude_patterns.empty?

      includes = parse_filter_patterns(include_patterns)
      excludes = parse_filter_patterns(exclude_patterns)
      non_operation_includes = includes.select(&.[1].empty?)
      non_operation_excludes = excludes.select(&.[1].empty?)
      operation_includes = includes.reject(&.[1].empty?)
      operation_excludes = excludes.reject(&.[1].empty?)

      paths.keys.each do |path|
        remove_path = (!non_operation_includes.empty? && !matches_any_path?(non_operation_includes, path)) ||
                      matches_any_path?(non_operation_excludes, path)
        paths.delete(path) if remove_path && !matches_any_path?(operation_includes, path)
      end

      paths.each do |path, path_item|
        unless matches_any_path?(non_operation_includes, path)
          path_item.operations.keys.each do |operation_name|
            if !operation_includes.empty? && !matches_operation?(operation_includes, path, operation_name)
              remove_operation(path_item, operation_name)
            end
          end
        end

        path_item.operations.keys.each do |operation_name|
          remove_operation(path_item, operation_name) if matches_operation?(operation_excludes, path, operation_name)
        end
      end

      paths.keys.each { |path| paths.delete(path) if paths[path].operations.empty? }
    end

    private def parse_filter_patterns(patterns : Array(String)) : Array(Tuple(String, Set(String)))
      patterns.map do |pattern|
        parts = pattern.split('#')
        path_pattern = parts[0]
        operation_list = parts[1]?
        operations = Set(String).new
        operation_list.try do |list|
          list.split(',').each do |operation|
            normalized = operation.strip.upcase
            operations << normalized unless normalized.empty?
          end
        end
        # Kiota treats names inside a path index as wildcards, so a filter for
        # `{id}` also selects a description that calls it `{user-id}`.
        {path_pattern.gsub(/\{[\w\d-]+\}/, "{*}"), operations}
      end
    end

    private def matches_any_path?(patterns : Array(Tuple(String, Set(String))), path : String) : Bool
      patterns.any? { |pattern, _| File.match?(pattern.downcase, path.downcase) }
    end

    private def matches_operation?(patterns : Array(Tuple(String, Set(String))), path : String, operation : String) : Bool
      patterns.any? do |pattern, operations|
        File.match?(pattern.downcase, path.downcase) && operations.includes?(operation.upcase)
      end
    end

    private def remove_operation(item : OpenAPI::OpenApiPathItem, operation : String) : Nil
      case operation.upcase
      when "GET"     then item.get = nil
      when "PUT"     then item.put = nil
      when "POST"    then item.post = nil
      when "DELETE"  then item.delete = nil
      when "OPTIONS" then item.options = nil
      when "HEAD"    then item.head = nil
      when "PATCH"   then item.patch = nil
      when "TRACE"   then item.trace = nil
      end
    end

    def create_source_model(root : OpenAPI::OpenApiUrlTreeNode) : CodeDOM::CodeNamespace
      @root_namespace = CodeDOM::CodeNamespace.init_root_namespace
      @model_definitions.clear
      @model_creation_depth = 0
      @materialized_component_names.clear
      @webhook_models.clear
      @multipart_properties_models.clear
      if rn = @root_namespace
        code_namespace = rn.add_namespace(@client_namespace_name)
        @models_namespace = rn.add_namespace(@models_namespace_name)
        trace_source_model_phase("initialize component indexes") { initialize_component_indexes }
        trace_source_model_phase("create request builders") { create_request_builder_class(code_namespace, root, root) }
        trace_source_model_phase("create webhook models") { create_webhook_models }
        trace_source_model_phase("map type definitions") { map_type_definitions(rn) }
        trace_source_model_phase("trim unused models") { trim_unused_models(rn) }
        rn
      else
        raise "failed to initialize root namespace"
      end
    end

    private def trace_source_model_phase(label : String, & : -> T) : T forall T
      return yield unless ENV["OPENAPI_TRACE"]? == "1"

      started = Time.instant
      span!(Tracing::Level::INFO, label).in_scope do
        result = yield
        info!("source model phase completed", phase: label, elapsed_ms: (Time.instant - started).total_milliseconds)
        result
      end
    end

    # Kiota indexes inheritance before walking the URL tree, but creates a
    # component declaration only when an operation reaches its schema. Keeping
    # this index separate from declarations prevents a filtered Graph document
    # from constructing every component model.
    private def initialize_component_indexes : Nil
      @component_schemas.clear
      @component_schemas_by_class_name.clear
      @derived_schema_names.clear
      return unless doc = @doc

      schemas = doc.components.try(&.schemas) || doc.definitions
      return unless schemas

      schemas.each do |schema_name, schema|
        @component_schemas[schema_name] = schema
        @component_schemas[schema_name.split('.').last] ||= schema
        @component_schemas_by_class_name[to_pascal_case(schema_name.split('.').last)] ||= schema
      end
      schemas.each do |schema_name, schema|
        schema.all_of.try do |members|
          members.each do |member|
            next unless reference = member.ref
            parent_name = to_pascal_case(reference.split('/').last.split('.').last)
            @derived_schema_names[parent_name] << schema_name unless @derived_schema_names[parent_name].includes?(schema_name)
          end
        end
      end
    end

    private def materialize_referenced_model(schema : OpenAPI::OpenApiSchema, *, include_derived : Bool = true) : Nil
      reference = schema.ref
      return unless reference
      materialize_component_by_reference(reference, include_derived: include_derived)
    end

    private def materialize_component_by_reference(reference : String, *, include_derived : Bool = true) : Nil
      models = @models_namespace
      return unless models

      schema_name = reference.split('/').last
      component_schema = @component_schemas[schema_name]? || @component_schemas[schema_name.split('.').last]?
      return unless component_schema

      class_name = to_pascal_case(schema_name.split('.').last)
      return if include_derived && @materialized_component_names.includes?(class_name)
      # A discriminator mapping and allOf inheritance can immediately lead
      # back to the class currently being built (DirectoryObject → User →
      # DirectoryObject in Microsoft Graph). Kiota uses a per-thread
      # discriminator lifecycle guard for this same re-entrant traversal.
      # The declaration is already registered before its members are walked,
      # so returning here preserves the eventual model closure while avoiding
      # repeatedly expanding an in-progress inheritance tree.
      return if @models_being_materialized.includes?(class_name)

      @models_being_materialized << class_name
      begin
        unless model_definition(class_name)
          trace_model_materialization(class_name)
          if Extensions::OpenApiSchemaExtensions.enum?(component_schema) && !Extensions::OpenApiSchemaExtensions.has_any_property?(component_schema)
            remember_model_definition(create_model_enum(models, component_schema, class_name))
          else
            remember_model_definition(create_model_class(models, component_schema, class_name))
          end
          trace_model_materialization_progress
        end
        materialize_derived_models(class_name) if include_derived
        @materialized_component_names << class_name if include_derived
      ensure
        @models_being_materialized.delete(class_name)
      end
    end

    private def materialize_derived_models(parent_name : String) : Nil
      if parent_schema = @component_schemas_by_class_name[parent_name]?
        if (discriminator = parent_schema.discriminator) &&
           (mapping = discriminator.mapping) &&
           !mapping.empty?
          descendants = descendant_schema_class_names(parent_name)
          mapping.each_value do |reference|
            mapped_class = to_pascal_case(reference.split('/').last.split('.').last)
            next unless descendants.includes?(mapped_class)

            materialize_component_by_reference(reference)
          end
          return
        end
      end

      @derived_schema_names[parent_name]?.try do |schema_names|
        schema_names.each do |schema_name|
          materialize_component_by_reference("#/components/schemas/#{schema_name}") if @component_schemas.has_key?(schema_name)
        end
      end
    end

    private def descendant_schema_class_names(parent_name : String) : Set(String)
      descendants = Set(String).new
      pending = Array(String).new
      @derived_schema_names[parent_name]?.try { |schema_names| pending.concat(schema_names) }
      while schema_name = pending.shift?
        class_name = to_pascal_case(schema_name.split('.').last)
        next unless descendants.add?(class_name)

        @derived_schema_names[class_name]?.try { |schema_names| pending.concat(schema_names) }
      end
      descendants
    end

    private def model_definition(name : String) : CodeDOM::CodeElement?
      if definition = @model_definitions[name]?
        return definition
      end
      models = @models_namespace
      return unless models
      # Only top-level model declarations belong in this index. A recursive
      # lookup can accidentally return an enum option (for example Graph's
      # `PrinterProcessingStateDetail::Deleted`) instead of the `Deleted`
      # model, which then prevents the referenced model from materializing.
      definition = models.get_child_elements(inner_only: true).find do |child|
        child.name == name && (child.is_a?(CodeDOM::CodeClass) || child.is_a?(CodeDOM::CodeEnum))
      end
      @model_definitions[name] = definition if definition
      definition
    end

    private def remember_model_definition(definition : CodeDOM::CodeElement) : CodeDOM::CodeElement
      @model_definitions[definition.name] = definition
      definition
    end

    private def trace_model_materialization_progress : Nil
      return unless ENV["OPENAPI_TRACE"]? == "1"
      count = @model_definitions.size
      return unless count % 100 == 0

      info!("component model materialization progress", model_count: count)
    end

    private def trace_model_materialization(class_name : String) : Nil
      return unless ENV["OPENAPI_TRACE_VERBOSE"]? == "1"

      info!("materializing component model", model_name: class_name, model_count: @model_definitions.size)
    end

    private def create_model_enum(
      ns : CodeDOM::CodeNamespace,
      schema : OpenAPI::OpenApiSchema,
      enum_name : String,
    ) : CodeDOM::CodeEnum
      code_enum = CodeDOM::CodeEnum.new(name: enum_name)
      if desc = schema.description
        code_enum.documentation.description_template = desc
      end
      if values = schema.enum_values
        values.each do |raw_value|
          value = case v = raw_value.raw
                  when String then v
                  else             v.to_s
                  end
          option = CodeDOM::CodeEnumOption.new(name: enum_option_name(value))
          option.serialization_name = value
          code_enum.add_option(option)
        end
      end
      ns.add_enum(code_enum)
      code_enum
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
                     "#{to_pascal_case(node_navigation_name(current_node))}#{ITEM_REQUEST_BUILDER_SUFFIX}"
                   else
                     "#{to_pascal_case(node_navigation_name(current_node))}#{REQUEST_BUILDER_SUFFIX}"
                   end

      code_class = CodeDOM::CodeClass.new(name: class_name)
      code_class.kind = CodeDOM::CodeClassKind::RequestBuilder
      ns.add_class(code_class)

      @class_map[current_node.path] = code_class

      create_url_management(code_class, current_node, is_root)
      create_raw_url_builder_method(code_class, is_root)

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

    private def create_webhook_models : Nil
      webhooks = @doc.try(&.webhooks)
      return if webhooks.nil? || webhooks.empty?
      models = @models_namespace
      return unless models

      webhooks.each do |webhook_name, path_item|
        path_item.operations.each do |http_method, operation|
          operation_suffix = http_method.downcase.capitalize
          base_name = to_pascal_case(webhook_name)
          if request_schema = Extensions::OpenApiOperationExtensions.request_schema(operation, @structured_mime_types)
            track_webhook_schema_model(models, request_schema, "#{base_name}#{operation_suffix}RequestBody")
          end
          (operation.responses || {} of String => OpenAPI::OpenApiResponse).each do |status_code, response|
            if response_schema = webhook_response_schema(response)
              track_webhook_schema_model(models, response_schema, "#{base_name}#{operation_suffix}#{status_code.upcase}Response")
            end
          end
        end
      end
    end

    private def webhook_response_schema(response : OpenAPI::OpenApiResponse) : OpenAPI::OpenApiSchema?
      resolved = Extensions::OpenApiOperationExtensions.resolve_response_ref(response, @doc.try(&.components))
      if content = resolved.content
        if schema = Extensions::OpenApiOperationExtensions.valid_schema(content, @structured_mime_types)
          return schema
        end
      end
      resolved.schema
    end

    private def track_webhook_schema_model(models : CodeDOM::CodeNamespace, schema : OpenAPI::OpenApiSchema, inline_name : String) : Nil
      if schema.ref
        if type = resolve_type_for_schema(schema)
          if definition = type.type_definition
            @webhook_models << definition.name
          end
        end
        return
      end
      if Extensions::OpenApiSchemaExtensions.object?(schema) || Extensions::OpenApiSchemaExtensions.has_any_property?(schema)
        definition = model_definition(inline_name)
        unless definition
          definition = remember_model_definition(create_model_class(models, schema, inline_name))
        end
        @webhook_models << definition.name
      else
        if type = resolve_type_for_schema(schema)
          if definition = type.type_definition
            @webhook_models << definition.name
          end
        end
      end
    end

    private def create_indexer_for_child(
      parent_class : CodeDOM::CodeClass,
      child_node : OpenAPI::OpenApiUrlTreeNode,
      parent_node : OpenAPI::OpenApiUrlTreeNode,
    )
      indexer = CodeDOM::CodeIndexer.new(name: "#{node_navigation_name(child_node)}-indexer")
      param_name = node_navigation_name(child_node).gsub("$", "").gsub("-", "")
      param = CodeDOM::CodeParameter.new(name: param_name)
      param.kind = CodeDOM::CodeParameterKind::Path

      if (seg = child_node.deduplicated_segment) && (m = seg.match(/\{([^}]+)\}/)) && (raw = m[1]?)
        param.serialization_name = sanitize_parameter_name_for_url(raw)
      end
      indexer.index_parameter = param

      param_type = resolve_indexer_parameter_type(child_node)
      if param_type
        param.type = param_type
      end

      child_nav_name = if child_node.item_subnamespace?
                         "#{to_pascal_case(node_navigation_name(child_node))}#{ITEM_REQUEST_BUILDER_SUFFIX}"
                       else
                         "#{to_pascal_case(node_navigation_name(child_node))}#{REQUEST_BUILDER_SUFFIX}"
                       end

      child_ns = Extensions::OpenApiUrlTreeNodeExtensions.node_namespace_from_path(
        child_node, @client_namespace_name
      )

      return_type = CodeDOM::CodeType.new(name: child_nav_name, namespace_name: child_ns)
      indexer.return_type = return_type

      parent_class.add_child_element(indexer)
    end

    private def create_property_for_child(
      parent_class : CodeDOM::CodeClass,
      child_node : OpenAPI::OpenApiUrlTreeNode,
    )
      prop_name = node_navigation_name(child_node)
      prop_type_name = if child_node.item_subnamespace?
                         "#{to_pascal_case(prop_name)}#{ITEM_REQUEST_BUILDER_SUFFIX}"
                       else
                         "#{to_pascal_case(prop_name)}#{REQUEST_BUILDER_SUFFIX}"
                       end

      child_ns = Extensions::OpenApiUrlTreeNodeExtensions.node_namespace_from_path(
        child_node, @client_namespace_name
      )

      prop = CodeDOM::CodeProperty.new(name: prop_name)
      prop.kind = CodeDOM::CodePropertyKind::RequestBuilder
      ct = CodeDOM::CodeType.new(name: prop_type_name, namespace_name: child_ns)
      prop.type = ct
      prop.deprecation = deprecation_for_node(child_node)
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
        create_operation_parameter_class(parent_class, http_method, operation, path_item)
        code_method = create_single_operation_method(http_method, operation, current_node, parent_class)
        parent_class.add_method(code_method)
      end
    end

    private def create_operation_parameter_class(
      parent_class : CodeDOM::CodeClass,
      http_method : String,
      operation : OpenAPI::OpenApiOperation,
      path_item : OpenAPI::OpenApiPathItem,
    ) : CodeDOM::CodeClass?
      query_params = (path_item.parameters || [] of OpenAPI::OpenApiParameter).select { |param| param.in == "query" }
      query_params += (operation.parameters || [] of OpenAPI::OpenApiParameter).select { |param| param.in == "query" }
      return nil if query_params.empty?

      op_name = http_method.downcase.capitalize
      class_name = "#{parent_class.name}#{op_name}QueryParameters"
      parameter_class = CodeDOM::CodeClass.new(name: class_name)
      parameter_class.kind = CodeDOM::CodeClassKind::QueryParameters
      parameter_class.documentation.description_template = operation.description || operation.summary || ""
      parent_class.add_child_element(parameter_class)

      query_params.each do |query_param|
        wire_name = query_param.name
        next if parameter_class.properties.any? { |prop| prop.wire_name == wire_name }

        code_name = unique_query_parameter_name(parameter_class, wire_name)
        prop = CodeDOM::CodeProperty.new(name: code_name)
        prop.kind = CodeDOM::CodePropertyKind::QueryParameter
        prop.documentation.description_template = query_param.description || ""
        if query_param.deprecated
          deprecation = CodeDOM::DeprecationInformation.new
          deprecation.description = "This query parameter is deprecated."
          prop.deprecation = deprecation
        end

        schema, default_schema = unwrap_query_parameter_schema(query_param.schema)
        if schema
          prop.type = query_parameter_type(parameter_class, http_method, wire_name, schema)
        else
          prop.type = CodeDOM::CodeType.new(name: "string")
        end
        set_property_default_value(prop, default_schema)

        if wire_name != code_name
          prop.serialization_name = wire_name
        end

        parameter_class.add_property(prop)
      end

      parameter_class
    end

    private def unique_query_parameter_name(parameter_class : CodeDOM::CodeClass, wire_name : String) : String
      base_name = Extensions::OpenApiUrlTreeNodeExtensions.sanitize_parameter_name_for_code_symbols(wire_name)
      return base_name unless parameter_class.contains_member?(base_name)

      suffix = 0
      loop do
        candidate = "#{base_name}#{suffix}"
        return candidate unless parameter_class.contains_member?(candidate)
        suffix += 1
      end
    end

    # ameba:disable Metrics/CyclomaticComplexity
    private def unwrap_query_parameter_schema(schema : OpenAPI::OpenApiSchema?) : {OpenAPI::OpenApiSchema?, OpenAPI::OpenApiSchema?}
      default_schema = nil
      current = schema
      visited = Set(OpenAPI::OpenApiSchema).new
      while current
        default_schema = current if default_schema.nil? && current.default
        all_of = current.all_of
        any_of = current.any_of
        one_of = current.one_of
        meaningful = !current.type.nil? || !current.format.to_s.empty? || !current.ref.to_s.empty? ||
                     Extensions::OpenApiSchemaExtensions.has_any_property?(current) ||
                     Extensions::OpenApiSchemaExtensions.enum?(current) ||
                     !current.items.nil?
        if all_of && all_of.size == 1 && (any_of.nil? || any_of.empty?) && (one_of.nil? || one_of.empty?) &&
           !meaningful && visited.add?(current)
          current = all_of[0]
        else
          break
        end
      end
      {current, default_schema}
    end

    private def query_parameter_type(
      parameter_class : CodeDOM::CodeClass,
      http_method : String,
      wire_name : String,
      schema : OpenAPI::OpenApiSchema,
    ) : CodeDOM::CodeType
      item_schema = schema.items.try { |items| unwrap_query_parameter_schema(items)[0] }
      enum_schema = if Extensions::OpenApiSchemaExtensions.array?(schema)
                      item_schema
                    else
                      schema
                    end

      if enum_schema
        inline_enum = enum_schema.ref.nil? || enum_schema.ref.try(&.empty?) == true
        if inline_enum && Extensions::OpenApiSchemaExtensions.enum?(enum_schema)
          enum_definition = create_inline_query_parameter_enum(parameter_class, http_method, wire_name, enum_schema)
          item_type = CodeDOM::CodeType.new(name: enum_definition.name)
          item_type.type_definition = enum_definition
          return item_type unless Extensions::OpenApiSchemaExtensions.array?(schema)

          collection_type = CodeDOM::CodeType.new(name: "array")
          collection_type.collection_kind = CodeDOM::CodeTypeCollectionKind::Array
          collection_type.type_definition = enum_definition
          collection_type.add_generic_type_parameter_value(item_type)
          return collection_type
        end
      end

      resolve_type_for_schema(schema) || CodeDOM::CodeType.new(name: "string")
    end

    private def create_inline_query_parameter_enum(
      parameter_class : CodeDOM::CodeClass,
      http_method : String,
      wire_name : String,
      schema : OpenAPI::OpenApiSchema,
    ) : CodeDOM::CodeEnum
      request_builder = parameter_class.parent.as(CodeDOM::CodeClass)
      namespace = request_builder.parent.as(CodeDOM::CodeNamespace)
      enum_name = "#{http_method.downcase.capitalize}#{to_pascal_case(Extensions::OpenApiUrlTreeNodeExtensions.sanitize_parameter_name_for_code_symbols(wire_name))}QueryParameterType"

      existing = namespace.find_child_by_name(enum_name, find_in_child_elements: false)
      return existing.as(CodeDOM::CodeEnum) if existing.is_a?(CodeDOM::CodeEnum)

      enum_definition = CodeDOM::CodeEnum.new(name: enum_name)
      enum_definition.documentation.description_template = schema.description || ""
      (schema.enum_values || [] of JSON::Any).each do |value|
        serialized = value.raw.to_s
        option = CodeDOM::CodeEnumOption.new(name: enum_option_name(serialized))
        option.serialization_name = serialized
        enum_definition.add_option(option)
      end
      namespace.add_enum(enum_definition)
      enum_definition
    end

    # ameba:disable Metrics/CyclomaticComplexity
    private def create_single_operation_method(
      http_method : String,
      operation : OpenAPI::OpenApiOperation,
      current_node : OpenAPI::OpenApiUrlTreeNode,
      parent_class : CodeDOM::CodeClass,
    ) : CodeDOM::CodeMethod
      code_method = CodeDOM::CodeMethod.new(name: http_method.downcase.capitalize)
      code_method.kind = method_kind_for_http_method(http_method)
      code_method.http_method = http_method_enum(http_method)

      if deprecation = deprecation_for_operation(operation)
        code_method.deprecation = deprecation
      end

      url_path = current_node.path.gsub('\\', '/')
      code_method.path_segment = url_path

      if documentation = operation.description || operation.summary
        code_method.documentation.description_template = documentation
      end
      if external_docs = operation.external_docs
        code_method.documentation.documentation_link = external_docs.url
        code_method.documentation.documentation_label = external_docs.description || ""
      end

      response_content_type = response_content_type_from_operation(operation)
      response_schema = Extensions::OpenApiOperationExtensions.response_schema(
        operation,
        components: @doc.try(&.components),
        mime_types: [response_content_type.split(';', 2).first]
      )
      if response_schema
        code_method.return_type = inline_collection_response_type(response_schema, parent_class, http_method) ||
                                  inline_composed_response_type(response_schema, parent_class, http_method) ||
                                  inline_response_enum_type(response_schema, parent_class, http_method) ||
                                  inline_response_type(response_schema, parent_class, http_method) ||
                                  resolve_type_for_schema(response_schema)
        if (rt = code_method.return_type.as?(CodeDOM::CodeType)) && !rt.type_definition
          rt.type_definition = model_definition(rt.name)
        end
      else
        # A successful response without a schema is Kiota's void result. Crystal
        # represents that contract explicitly as Nil rather than leaving a
        # writer-specific implicit return type.
        code_method.return_type = default_response_type(response_content_type, http_method)
      end

      code_method.response_content_type = response_content_type
      code_method.add_accepted_response_types([response_content_type])

      if paging = operation.paging_extension
        paging_information = CodeDOM::PagingInformation.new
        paging_information.item_name = paging.item_name
        paging_information.next_link_name = paging.next_link_name
        paging_information.operation_name = paging.operation_name
        code_method.paging_information = paging_information
      end

      if body = operation.request_body_obj
        add_request_body_parameter(code_method, body, operation, current_node, http_method)
      end

      if params = operation.parameters
        params.each do |param|
          if param.in == "body" && (schema = param.schema)
            add_body_parameter(code_method, schema)
          end
        end
      end

      add_error_mappings(operation, current_node, code_method)

      code_method
    end

    private def default_response_type(content_type : String, http_method : String = "GET") : CodeDOM::CodeType
      if http_method == "HEAD"
        CodeDOM::CodeType.new(name: "Nil")
      elsif content_type.downcase.split(';', 2).first == "application/octet-stream"
        CodeDOM::CodeType.new(name: "binary")
      else
        CodeDOM::CodeType.new(name: "Nil")
      end
    end

    private def inline_response_type(
      schema : OpenAPI::OpenApiSchema,
      parent_class : CodeDOM::CodeClass,
      http_method : String,
    ) : CodeDOM::CodeTypeBase?
      return nil if schema.ref
      return nil unless Extensions::OpenApiSchemaExtensions.object?(schema)
      return nil unless models = @models_namespace

      base_name = parent_class.name.gsub(ITEM_REQUEST_BUILDER_SUFFIX, "").gsub(REQUEST_BUILDER_SUFFIX, "")
      class_name = "#{base_name}#{http_method.downcase.capitalize}Response"
      definition = model_definition(class_name)
      model = if definition.is_a?(CodeDOM::CodeClass)
                definition
              else
                remember_model_definition(create_model_class(models, schema, class_name)).as(CodeDOM::CodeClass)
              end
      type = CodeDOM::CodeType.new(name: class_name, namespace_name: @models_namespace_name)
      type.type_definition = model
      type
    end

    private def inline_response_enum_type(
      schema : OpenAPI::OpenApiSchema,
      parent_class : CodeDOM::CodeClass,
      http_method : String,
    ) : CodeDOM::CodeType?
      return nil if schema.ref
      return nil unless Extensions::OpenApiSchemaExtensions.enum?(schema)
      return nil unless models = @models_namespace

      base_name = parent_class.name.gsub(ITEM_REQUEST_BUILDER_SUFFIX, "").gsub(REQUEST_BUILDER_SUFFIX, "")
      enum_name = "#{base_name}#{http_method.downcase.capitalize}Response"
      definition = model_definition(enum_name)
      enum_definition = if definition.is_a?(CodeDOM::CodeEnum)
                          definition
                        else
                          remember_model_definition(create_model_enum(models, schema, enum_name)).as(CodeDOM::CodeEnum)
                        end
      type = CodeDOM::CodeType.new(name: enum_name, namespace_name: @models_namespace_name)
      type.type_definition = enum_definition
      type
    end

    private def inline_composed_response_type(
      schema : OpenAPI::OpenApiSchema,
      parent_class : CodeDOM::CodeClass,
      http_method : String,
    ) : CodeDOM::CodeTypeBase?
      if target = unwrap_lonely_nullable_any_of(schema)
        return resolve_type_for_schema(target)
      end
      one_of = schema.one_of
      any_of = schema.any_of
      has_one_of = one_of && !one_of.empty?
      has_any_of = any_of && !any_of.empty?
      return nil unless has_one_of || has_any_of

      base_name = parent_class.name.gsub(ITEM_REQUEST_BUILDER_SUFFIX, "").gsub(REQUEST_BUILDER_SUFFIX, "")
      class_name = "#{base_name}#{http_method.downcase.capitalize}Response#{intersection_schema?(schema) ? "Intersection" : "Union"}"
      create_composed_type(schema, class_name)
    end

    private def inline_collection_response_type(
      schema : OpenAPI::OpenApiSchema,
      parent_class : CodeDOM::CodeClass,
      http_method : String,
    ) : CodeDOM::CodeType?
      return nil unless Extensions::OpenApiSchemaExtensions.array?(schema)
      return nil unless items = schema.items
      return nil unless item_type = inline_response_type(items, parent_class, http_method)

      collection = CodeDOM::CodeType.new(name: "array")
      collection.collection_kind = CodeDOM::CodeTypeCollectionKind::Complex
      collection.add_generic_type_parameter_value(item_type)
      collection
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
      Extensions::OpenApiUrlTreeNodeExtensions.get_navigation_property_name(node)
    end

    private def node_schema_name(node : OpenAPI::OpenApiUrlTreeNode) : String
      schema = response_schema_for_node(node)
      Extensions::OpenApiUrlTreeNodeExtensions.get_navigation_property_name(node, schema: schema)
    end

    private def node_operation(node : OpenAPI::OpenApiUrlTreeNode) : OpenAPI::OpenApiOperation?
      label = OpenAPI::OpenApiUrlTreeNode::DEFAULT_LABEL
      if item = node.path_items[label]?
        item.operations.values.first?
      end
    end

    private def response_schema_for_node(node : OpenAPI::OpenApiUrlTreeNode) : OpenAPI::OpenApiSchema?
      if op = node_operation(node)
        return nil unless responses = op.responses
        %w[200 201 2XX].each do |code|
          if resp = responses[code]?
            return resolve_response_schema(resp)
          end
        end
        responses.each do |code, resp|
          if code.starts_with?('2')
            return resolve_response_schema(resp)
          end
        end
      end
      nil
    end

    # ameba:disable Metrics/CyclomaticComplexity
    private def resolve_response_schema(response : OpenAPI::OpenApiResponse) : OpenAPI::OpenApiSchema?
      if schema = response.schema
        return schema
      end
      if content = response.content
        if media = content["application/json"]?
          return media.schema
        end
      end
      if ref = response.ref
        return nil if ref.empty?
        parts = ref.split('/')
        key = parts.last?
        if key && (components = @doc.try(&.components)) && (comp_responses = components.responses)
          if comp_response = comp_responses[key]?
            if schema = comp_response.schema
              return schema
            end
            if content = comp_response.content
              if media = content["application/json"]?
                return media.schema
              end
            end
          end
        end
      end
      nil
    end

    # ameba:disable Metrics/CyclomaticComplexity
    def create_model_class(
      ns : CodeDOM::CodeNamespace,
      schema : OpenAPI::OpenApiSchema,
      class_name : String,
    ) : CodeDOM::CodeClass
      if existing = ns.find_child_by_name(class_name, find_in_child_elements: false)
        return existing.as(CodeDOM::CodeClass) if existing.is_a?(CodeDOM::CodeClass)
      end

      klass = CodeDOM::CodeClass.new(name: class_name)
      klass.kind = CodeDOM::CodeClassKind::Model
      # Register the declaration before resolving its members. Referenced
      # component schemas may be recursive, and Kiota's lifecycle does the
      # equivalent before it descends into properties.
      ns.add_class(klass)

      if desc = schema.description
        klass.documentation.description_template = desc
      end

      if all_of = schema.all_of
        ref_members = all_of.select { |member| (member_ref = member.ref) && !member_ref.empty? }
        inline_members = all_of.select { |member| (member_ref = member.ref).nil? || member_ref.empty? }

        if ref_members.size == 1 && (inline_members.size == 1 || schema.properties)
          parent_ref = ref_members.first.ref || ""
          parent_name = parent_ref.to_s.split('/').last.split('.').last
          klass.parent_class_name = to_pascal_case(parent_name)
          materialize_referenced_model(ref_members.first, include_derived: false)
        end
      end

      if (disc = schema.discriminator) && (pn = disc.property_name)
        klass.discriminator_property_name = pn
        if mapping = disc.mapping
          mapping.each do |key, ref|
            class_ref = ref.split('/').last.split('.').last
            klass.discriminator_mapping[key.gsub("#", "")] = to_pascal_case(class_ref)
          end
        end
      end

      # Port of Kiota's CreatePropertiesForModelClass depth guard. The class
      # stays declared so references remain valid; only its recursive member
      # expansion stops at the documented limit.
      return klass if @model_creation_depth >= 50

      @model_creation_depth += 1
      begin
        required_names = if (req = schema.required) && req.is_a?(Array)
                           req.map(&.to_s).to_set
                         else
                           Set(String).new
                         end

        has_parent = !klass.parent_class_name.empty?
        if props = schema.properties
          props.each do |prop_name, prop_schema|
            next if has_parent && prop_name.starts_with?('@')
            sanitized = sanitize_property_name(prop_name)
            create_property_for_schema(klass, sanitized, prop_schema, original_name: prop_name, required: required_names.includes?(prop_name))
          end
        end

        if intersection_schema?(schema)
          add_intersection_properties(klass, schema)
        end

        if all_of = schema.all_of
          all_of.each do |member|
            if member_props = member.properties
              member_props.each do |prop_name, prop_schema|
                next if has_parent && prop_name.starts_with?('@')
                sanitized = sanitize_property_name(prop_name)
                next if klass.properties.any? { |property| property.name == sanitized }
                create_property_for_schema(klass, sanitized, prop_schema, original_name: prop_name, required: required_names.includes?(prop_name))
              end
            end
          end
        end
      ensure
        @model_creation_depth -= 1
      end
      klass
    end

    # ameba:disable Metrics/CyclomaticComplexity
    private def create_property_for_schema(
      parent_class : CodeDOM::CodeClass,
      property_name : String,
      schema : OpenAPI::OpenApiSchema,
      *,
      required : Bool = false,
      original_name : String? = nil,
    )
      unwrapped_nullable = false
      if inline_type = inline_object_property_type(parent_class, property_name, schema)
        prop_type = inline_type
      elsif target = unwrap_lonely_nullable_any_of(schema)
        prop_type = resolve_type_for_schema(target)
        unwrapped_nullable = true
      elsif ((one_of = schema.one_of) && !one_of.empty?) || ((any_of = schema.any_of) && !any_of.empty?)
        union_class_name = composed_class_name(parent_class.name, property_name, schema)
        prop_type = create_composed_type(schema, union_class_name)
      else
        prop_type = resolve_type_for_schema(schema)
      end

      prop = CodeDOM::CodeProperty.new(name: property_name)
      prop.kind = CodeDOM::CodePropertyKind::Custom
      prop.type = prop_type
      # A non-required OpenAPI property can be absent from a payload, so it must
      # remain nilable even if its schema itself is not nullable.
      if prop_type
        prop_type.nullable = schema.nullable? || referenced_schema_nullable?(schema) || !required || unwrapped_nullable
      end
      prop.read_only = schema.read_only || false
      prop.write_only = schema.write_only || false
      prop.required = required
      if original_name && original_name != property_name
        prop.serialization_name = original_name
      end
      if desc = schema.description
        prop.documentation.description_template = desc
      end
      prop.deprecation = deprecation_for_schema(schema)
      set_property_default_value(prop, schema)
      parent_class.add_property(prop)
      prop
    end

    # Port of KiotaBuilder.SetPropertyDefaultValue / TryNormalizeStringDefaultValue.
    # Only custom model properties receive defaults in Crystal; query parameters
    # remain nullable strings without defaults (matching upstream Crystal behavior).
    private def set_property_default_value(prop : CodeDOM::CodeProperty, schema : OpenAPI::OpenApiSchema?) : Nil
      return unless prop.kind == CodeDOM::CodePropertyKind::Custom
      return unless schema
      return unless default = schema.default

      case raw = default.raw
      when String
        return if raw.empty? || raw.compare("null", case_insensitive: true) == 0
        if normalized = normalize_string_default_value(prop, raw)
          prop.default_value = normalized
        end
      when Bool
        prop.default_value = raw ? "true" : "false"
      when Int64, Float64
        prop.default_value = default.to_json
      end
    end

    private def normalize_string_default_value(prop : CodeDOM::CodeProperty, value : String) : String?
      type_name = prop.type.try(&.name).to_s.downcase
      case type_name
      when "boolean"
        case value.strip.downcase
        when "true"  then "true"
        when "false" then "false"
        else              nil
        end
      when "byte", "decimal", "double", "float", "int", "int64", "integer", "number", "sbyte"
        normalize_numeric_default_value(value, type_name)
      else
        "\"#{value}\""
      end
    end

    # ameba:disable Metrics/CyclomaticComplexity
    private def normalize_numeric_default_value(value : String, type_name : String) : String?
      literal = value.strip
      parsed = JSON.parse(literal)
      case raw = parsed.raw
      when Int64
        valid = case type_name
                when "byte"                        then raw >= 0 && raw <= 255
                when "sbyte"                       then raw >= -128 && raw <= 127
                when "int", "integer"              then raw >= Int32::MIN && raw <= Int32::MAX
                when "int64"                       then true
                when "double", "number", "decimal" then true
                when "float"                       then raw >= -Float32::MAX && raw <= Float32::MAX
                else                                    false
                end
        valid ? literal : nil
      when Float64
        return nil unless raw.finite?
        case type_name
        when "double", "number", "decimal"
          literal
        when "float"
          raw >= -Float32::MAX && raw <= Float32::MAX ? literal : nil
        else
          nil
        end
      else
        nil
      end
    rescue JSON::ParseException
      nil
    end

    private def deprecation_for_operation(operation : OpenAPI::OpenApiOperation) : CodeDOM::DeprecationInformation?
      return nil unless operation.deprecated
      info = CodeDOM::DeprecationInformation.new
      info.is_deprecated = true
      if extension = operation.deprecation_extension
        info.description = extension.description || ""
        info.version = extension.version || ""
      else
        info.description = "This operation is deprecated."
      end
      info
    end

    private def deprecation_for_schema(schema : OpenAPI::OpenApiSchema) : CodeDOM::DeprecationInformation?
      return nil unless schema.deprecated
      info = CodeDOM::DeprecationInformation.new
      info.is_deprecated = true
      if extension = schema.deprecation_extension
        info.description = extension.description || ""
        info.version = extension.version || ""
      end
      info
    end

    private def deprecation_for_node(node : OpenAPI::OpenApiUrlTreeNode) : CodeDOM::DeprecationInformation?
      path_item = node.path_items[OpenAPI::OpenApiUrlTreeNode::DEFAULT_LABEL]?
      return nil unless path_item
      operations = path_item.operations
      return nil if operations.empty?
      return nil unless operations.values.all?(&.deprecated)
      operations.values.compact_map { |operation| deprecation_for_operation(operation) }.find(&.is_deprecated?)
    end

    # Kiota's CreatePropertiesForModelClass materializes an inline object
    # schema as a declaration named after its owning model and property. Keep
    # empty objects dynamic, but expose object schemas with declared fields as
    # navigable Crystal models.
    private def inline_object_property_type(
      parent_class : CodeDOM::CodeClass,
      property_name : String,
      schema : OpenAPI::OpenApiSchema,
    ) : CodeDOM::CodeType?
      if Extensions::OpenApiSchemaExtensions.array?(schema)
        return unless items = schema.items
        return unless inline_object_schema?(items)

        item_type = materialize_inline_property_model(parent_class, property_name, items)
        collection_type = CodeDOM::CodeType.new(name: "array")
        collection_type.collection_kind = CodeDOM::CodeTypeCollectionKind::Complex
        collection_type.add_generic_type_parameter_value(item_type)
        return collection_type
      end

      return unless inline_object_schema?(schema)
      materialize_inline_property_model(parent_class, property_name, schema)
    end

    private def inline_object_schema?(schema : OpenAPI::OpenApiSchema) : Bool
      reference = schema.ref
      (reference.nil? || reference.empty?) &&
        Extensions::OpenApiSchemaExtensions.object?(schema) &&
        Extensions::OpenApiSchemaExtensions.has_any_property?(schema)
    end

    private def materialize_inline_property_model(
      parent_class : CodeDOM::CodeClass,
      property_name : String,
      schema : OpenAPI::OpenApiSchema,
    ) : CodeDOM::CodeType
      models = @models_namespace || raise "models namespace is required to materialize inline property models"
      class_name = "#{parent_class.name}#{to_pascal_case(property_name)}"
      definition = model_definition(class_name)
      model = if definition.is_a?(CodeDOM::CodeClass)
                definition
              else
                remember_model_definition(create_model_class(models, schema, class_name)).as(CodeDOM::CodeClass)
              end
      type = CodeDOM::CodeType.new(name: class_name, namespace_name: @models_namespace_name)
      type.type_definition = model
      type
    end

    # Port of KiotaBuilder.CreateComposedModelDeclaration. Preserve OpenAPI
    # composition in the CodeDOM; language refiners decide whether a target
    # needs a wrapper class. Eagerly flattening anyOf recursively creates one
    # class for every nested combination in large descriptions such as Graph.
    private def create_composed_type(schema : OpenAPI::OpenApiSchema, class_name : String) : CodeDOM::CodeComposedTypeBase
      composed = if intersection_schema?(schema)
                   CodeDOM::CodeIntersectionType.new(class_name)
                 else
                   CodeDOM::CodeUnionType.new(class_name)
                 end
      composed.target_namespace = @models_namespace

      members = schema.any_of || schema.one_of || [] of OpenAPI::OpenApiSchema
      members.each_with_index do |member, index|
        member_type = composed_member_type(member, class_name, index)
        composed.add_type(member_type) unless composed.contains_type?(member_type)
      end
      composed
    end

    private def composed_member_type(member : OpenAPI::OpenApiSchema, composed_name : String, index : Int32) : CodeDOM::CodeType
      if Extensions::OpenApiSchemaExtensions.object?(member) && member.ref.nil? &&
         Extensions::OpenApiSchemaExtensions.has_any_property?(member)
        member_name = composed_member_class_name(composed_name, index)
        if models = @models_namespace
          definition = model_definition(member_name)
          model = if definition.is_a?(CodeDOM::CodeClass)
                    definition
                  else
                    remember_model_definition(create_model_class(models, member, member_name)).as(CodeDOM::CodeClass)
                  end
          type = CodeDOM::CodeType.new(name: member_name, namespace_name: @models_namespace_name)
          type.type_definition = model
          return type
        end
      end

      resolve_type_for_schema(member) || CodeDOM::CodeType.new(name: "object")
    end

    private def composed_member_class_name(composed_name : String, index : Int32) : String
      suffix = "Member#{index + 1}"
      name = "#{composed_name}#{suffix}"
      return name if name.size <= MAX_COMPOSED_CLASS_NAME_LENGTH

      digest = Digest::SHA256.hexdigest(name)[0, 16]
      prefix_size = MAX_COMPOSED_CLASS_NAME_LENGTH - digest.size - 1
      "#{name[0, prefix_size]}#{digest}"
    end

    # Crystal emits one file per generated model. Preserve the descriptive
    # Kiota-style name when possible, but make deeply nested composed types
    # portable to filesystems with a 255-byte filename limit. The digest keeps
    # otherwise identical prefixes collision-free and stable across runs.
    private def composed_class_name(parent_name : String, property_name : String, schema : OpenAPI::OpenApiSchema) : String
      suffix = intersection_schema?(schema) ? "Intersection" : "Union"
      name = "#{parent_name}#{to_pascal_case(property_name)}#{suffix}"
      return name if name.size <= MAX_COMPOSED_CLASS_NAME_LENGTH

      digest = Digest::SHA256.hexdigest(name)[0, 16]
      prefix_size = MAX_COMPOSED_CLASS_NAME_LENGTH - digest.size - 1
      "#{name[0, prefix_size]}#{digest}"
    end

    private def intersection_schema?(schema : OpenAPI::OpenApiSchema) : Bool
      return false unless Extensions::OpenApiSchemaExtensions.inclusive_union?(schema)
      members = schema.any_of || [] of OpenAPI::OpenApiSchema
      members.all? do |member|
        resolved = resolve_schema_reference(member)
        Extensions::OpenApiSchemaExtensions.object?(resolved) ||
          Extensions::OpenApiSchemaExtensions.has_any_property?(resolved) ||
          !resolved.all_of.nil?
      end
    end

    private def add_intersection_properties(
      klass : CodeDOM::CodeClass,
      schema : OpenAPI::OpenApiSchema,
      visited : Set(String) = Set(String).new,
    ) : Nil
      source = resolve_schema_reference(schema)
      if ref = schema.ref
        return if visited.includes?(ref)
        visited << ref
      end

      required_names = (source.required || [] of String).to_set
      if props = source.properties
        props.each do |prop_name, prop_schema|
          sanitized = sanitize_property_name(prop_name)
          next if klass.properties.any? { |property| property.name == sanitized }
          create_property_for_schema(klass, sanitized, prop_schema,
            original_name: prop_name, required: required_names.includes?(prop_name))
        end
      end
      if all_of = source.all_of
        all_of.each { |member| add_intersection_properties(klass, member, visited) }
      end
      if any_of = source.any_of
        any_of.each { |member| add_intersection_properties(klass, member, visited) }
      end
    end

    private def resolve_schema_reference(schema : OpenAPI::OpenApiSchema) : OpenAPI::OpenApiSchema
      return schema unless ref = schema.ref
      return schema unless components = @doc.try(&.components)
      return schema unless schemas = components.schemas

      schema_name = ref.split('/').last
      schemas[schema_name]? || schemas[schema_name.split('.').last]? || schema
    end

    private def member_type_name(member : OpenAPI::OpenApiSchema, idx : Int32) : String
      if ref = member.ref
        ref.split('/').last.split('.').last
      elsif t = member.type
        "#{t}#{idx}"
      else
        "variant#{idx}"
      end
    end

    private def sanitize_property_name(name : String) : String
      name.gsub("@", "").gsub(".", "_")
    end

    private def sanitize_parameter_name_for_url(name : String) : String
      return name if name.empty?

      encoded = URI.encode_www_form(name)
      encoded = encoded.gsub("-", "%2D")
      encoded = encoded.gsub(".", "%2E")
      encoded = encoded.gsub("~", "%7E")
      encoded
    end

    private def unwrap_collection_wrapper(schema : OpenAPI::OpenApiSchema) : OpenAPI::OpenApiSchema?
      return nil unless schema.type == "object"
      props = schema.properties
      return nil unless props && props.size == 1
      value_prop = props["value"]?
      return nil unless value_prop
      items = value_prop.items
      return nil unless items && value_prop.type == "array"
      items
    end

    # Port of Kiota's CreateComposedModelDeclaration "lonely nullable" unwrapping.
    # When an anyOf/oneOf has exactly 2 entries and one is a bare nullable object
    # or a null-only schema, unwrap to the other meaningful reference entry.
    private def unwrap_lonely_nullable_any_of(schema : OpenAPI::OpenApiSchema) : OpenAPI::OpenApiSchema?
      members = if (any_of = schema.any_of) && any_of.size == 2
                  any_of
                elsif (one_of = schema.one_of) && one_of.size == 2
                  one_of
                else
                  return nil
                end

      nullable_entry = members.find { |x| null_only_schema?(x) || bare_nullable?(x) }
      return nil unless nullable_entry

      members.find do |x|
        !null_only_schema?(x) && !bare_nullable?(x) &&
          !Extensions::OpenApiSchemaExtensions.schema_name(x).empty?
      end
    end

    private def null_only_schema?(schema : OpenAPI::OpenApiSchema) : Bool
      type_values = schema.type_values
      return true if type_values.size == 1 && type_values[0] == "null"
      if enum_values = schema.enum_values
        return true unless enum_values.empty?
        return enum_values.all? { |value| value.raw.nil? || value.raw == "null" }
      end
      false
    end

    private def bare_nullable?(schema : OpenAPI::OpenApiSchema) : Bool
      return false unless schema.type == "object"
      # In OpenAPI 3.1, nullable is a schema-level property; in 3.0 it's in the type array.
      # The MS Graph spec uses "nullable": true on the schema.
      return false unless schema.nullable?
      return false if Extensions::OpenApiSchemaExtensions.has_any_property?(schema)
      return false if Extensions::OpenApiSchemaExtensions.referenced_schema?(schema)
      return false if Extensions::OpenApiSchemaExtensions.enum?(schema)
      return false if Extensions::OpenApiSchemaExtensions.array?(schema)
      return false if schema.any_of || schema.one_of || schema.all_of
      true
    end

    # ameba:disable Metrics/CyclomaticComplexity
    private def resolve_type_for_schema(schema : OpenAPI::OpenApiSchema) : CodeDOM::CodeType?
      if Extensions::OpenApiSchemaExtensions.array?(schema)
        ct = CodeDOM::CodeType.new(name: "array")
        if items = schema.items
          if item_type = resolve_type_for_schema(items)
            ct.add_generic_type_parameter_value(item_type)
          end
          ct.collection_kind = primitive_type?(items) ? CodeDOM::CodeTypeCollectionKind::Array : CodeDOM::CodeTypeCollectionKind::Complex
        else
          ct.collection_kind = CodeDOM::CodeTypeCollectionKind::Array
        end
        ct
      elsif schema.ref && (name = Extensions::OpenApiSchemaExtensions.class_name(schema))
        materialize_referenced_model(schema)
        ct = CodeDOM::CodeType.new(name: to_pascal_case(name), namespace_name: @models_namespace_name)
        ct.type_definition = model_definition(ct.name)
        ct
      elsif Extensions::OpenApiSchemaExtensions.enum?(schema)
        CodeDOM::CodeType.new(name: "string")
      elsif target = unwrap_lonely_nullable_any_of(schema)
        resolve_type_for_schema(target)
      elsif value_array = unwrap_collection_wrapper(schema)
        ct = CodeDOM::CodeType.new(name: "array")
        if item_type = resolve_type_for_schema(value_array)
          ct.add_generic_type_parameter_value(item_type)
        end
        ct.collection_kind = primitive_type?(value_array) ? CodeDOM::CodeTypeCollectionKind::Array : CodeDOM::CodeTypeCollectionKind::Complex
        ct
      elsif Extensions::OpenApiSchemaExtensions.odata_primitive_type?(schema)
        odata_type_member = find_odata_type_member(schema)
        if odata_type_member
          fmt = odata_type_member.format || schema.format
          Extensions::OpenApiSchemaExtensions.get_primitive_type(odata_type_member, fmt)
        else
          CodeDOM::CodeType.new(name: "string")
        end
      elsif Extensions::OpenApiSchemaExtensions.object?(schema)
        CodeDOM::CodeType.new(name: "object")
      else
        Extensions::OpenApiSchemaExtensions.get_primitive_type(schema, schema.format) ||
          CodeDOM::CodeType.new(name: Extensions::OpenApiSchemaExtensions.type_for_schema(schema))
      end
    end

    private def referenced_schema_nullable?(schema : OpenAPI::OpenApiSchema) : Bool
      return false unless reference = schema.ref

      schema_name = reference.split('/').last
      @component_schemas[schema_name]?.try(&.nullable?) ||
        @component_schemas[schema_name.split('.').last]?.try(&.nullable?) ||
        false
    end

    private def primitive_type?(schema : OpenAPI::OpenApiSchema) : Bool
      return false if Extensions::OpenApiSchemaExtensions.enum?(schema)
      t = schema.type
      return false if t.nil?
      PRIMITIVE_TYPES.includes?(t)
    end

    private def find_odata_type_member(schema : OpenAPI::OpenApiSchema) : OpenAPI::OpenApiSchema?
      {% for field in %w[one_of any_of] %}
        if members = schema.{{ field.id }}
          members.each do |member|
            member_type = member.type
            if member_type == "number" || member_type == "integer"
              return member
            end
          end
        end
      {% end %}
      nil
    end

    private def create_url_management(
      current_class : CodeDOM::CodeClass,
      current_node : OpenAPI::OpenApiUrlTreeNode,
      is_api_client : Bool,
    )
      url_template_value = Extensions::OpenApiUrlTreeNodeExtensions.get_url_template(current_node)

      url_template_prop = CodeDOM::CodeProperty.new(name: "url_template")
      url_template_prop.kind = CodeDOM::CodePropertyKind::UrlTemplate
      url_template_prop.default_value = url_template_value
      current_class.add_property(url_template_prop)

      request_adapter_prop = CodeDOM::CodeProperty.new(name: "request_adapter")
      request_adapter_prop.kind = CodeDOM::CodePropertyKind::RequestAdapter
      current_class.add_property(request_adapter_prop)

      path_params_prop = CodeDOM::CodeProperty.new(name: "path_parameters")
      path_params_prop.kind = CodeDOM::CodePropertyKind::PathParameters
      current_class.add_property(path_params_prop)

      if is_api_client && (url = @api_root_url)
        current_class.api_root_url = url
      end

      url_template_prop
    end

    private def create_raw_url_builder_method(
      parent_class : CodeDOM::CodeClass,
      is_root : Bool,
    ) : Nil
      return if is_root

      method = CodeDOM::CodeMethod.new(name: "with_url", kind: CodeDOM::CodeMethodKind::RawUrlBuilder)
      param = CodeDOM::CodeParameter.new(name: "raw_url", kind: CodeDOM::CodeParameterKind::RawUrl)
      param.type = CodeDOM::CodeType.new(name: "String")
      method.add_parameter(param)
      method.parent = parent_class
      parent_class.add_method(method)
    end

    private def resolve_indexer_parameter_type(node : OpenAPI::OpenApiUrlTreeNode) : CodeDOM::CodeType?
      label = OpenAPI::OpenApiUrlTreeNode::DEFAULT_LABEL
      return unless node.has_operations?(label)

      path_item = node.path_items[label]?
      return unless path_item

      param_name = node_navigation_name(node)

      param = (path_item.parameters || [] of OpenAPI::OpenApiParameter).find { |par| par.name == param_name }
      unless param
        path_item.operations.each_value do |op|
          param = (op.parameters || [] of OpenAPI::OpenApiParameter).find { |par| par.name == param_name }
          break if param
        end
      end

      return unless param
      return unless schema = param.schema

      resolve_type_for_schema(schema)
    end

    private def add_request_body_parameter(
      code_method : CodeDOM::CodeMethod,
      body : OpenAPI::OpenApiRequestBody,
      operation : OpenAPI::OpenApiOperation,
      current_node : OpenAPI::OpenApiUrlTreeNode,
      http_method : String,
    ) : Nil
      content = body.content
      return if content.nil? || content.empty?

      content_type, media, body_schema = if selected = select_request_body_media(content)
                                           selected
                                         else
                                           fallback_content_type = content_type_from_body(body)
                                           return unless fallback_content_type
                                           fallback_media = content[fallback_content_type]?
                                           return unless fallback_media
                                           fallback_schema = fallback_media.schema
                                           return unless fallback_schema
                                           {fallback_content_type, fallback_media, fallback_schema}
                                         end

      body_param = CodeDOM::CodeParameter.new(name: "body")
      body_param.kind = CodeDOM::CodeParameterKind::RequestBody
      body_param.type = build_request_body_type(body, content, media, body_schema, operation, current_node, http_method)
      code_method.add_parameter(body_param)
      code_method.content_type = content_type
    end

    private def select_request_body_media(content : Hash(String, OpenAPI::OpenApiMediaType)) : Tuple(String, OpenAPI::OpenApiMediaType, OpenAPI::OpenApiSchema)?
      selected_schema = nil
      content.each do |mime, media|
        next unless schema = media.schema
        next unless Extensions::OpenApiOperationExtensions.valid_media_type?(mime, @structured_mime_types)
        selected_schema = schema
        break
      end
      return nil unless schema = selected_schema

      matching_keys = content.compact_map do |mime, media|
        media_schema = media.schema
        mime if media_schema && media_schema.same?(schema)
      end
      content_type = select_structured_mime_type(matching_keys) || matching_keys.first?
      return nil unless content_type
      media = content[content_type]?
      return nil unless media
      {content_type, media, schema}
    end

    private def build_request_body_type(
      body : OpenAPI::OpenApiRequestBody,
      content : Hash(String, OpenAPI::OpenApiMediaType),
      media : OpenAPI::OpenApiMediaType,
      schema : OpenAPI::OpenApiSchema,
      operation : OpenAPI::OpenApiOperation,
      current_node : OpenAPI::OpenApiUrlTreeNode,
      http_method : String,
    ) : CodeDOM::CodeTypeBase
      if multipart = multipart_request_body_type(body, content, media, schema, current_node, http_method)
        return multipart
      end
      request_body_model_type(schema, current_node, http_method)
    end

    # ameba:disable Metrics/CyclomaticComplexity
    private def multipart_request_body_type(
      body : OpenAPI::OpenApiRequestBody,
      content : Hash(String, OpenAPI::OpenApiMediaType),
      media : OpenAPI::OpenApiMediaType,
      schema : OpenAPI::OpenApiSchema,
      current_node : OpenAPI::OpenApiUrlTreeNode,
      http_method : String,
    ) : CodeDOM::CodeType?
      properties = schema.properties
      return nil unless properties
      return nil unless Extensions::OpenApiOperationExtensions.multipart_form_data_schema?(content, @structured_mime_types)
      return nil unless Extensions::OpenApiOperationExtensions.multipart_top_mime_type?(content, @structured_mime_types)

      encoding = media.encoding
      if encoding && !encoding.empty?
        properties.each do |property_name, property_schema|
          selected = if property_encoding = encoding[property_name]?
                       content_type = property_encoding.content_type
                       if content_type.nil? || content_type.empty?
                         supported_multipart_default?(property_schema)
                       else
                         @structured_mime_types.contains?(content_type)
                       end
                     else
                       supported_multipart_default?(property_schema)
                     end
          create_multipart_property_type(property_schema, current_node, http_method) if selected
        end
        return multipart_body_type
      end

      if content.size == 1 && properties.values.any? { |property_schema| supported_multipart_default?(property_schema) }
        properties.each_value do |property_schema|
          create_multipart_property_type(property_schema, current_node, http_method) if supported_multipart_default?(property_schema)
        end
        return multipart_body_type
      end

      nil
    end

    private def multipart_body_type : CodeDOM::CodeType
      type = CodeDOM::CodeType.new(name: "MultipartBody")
      type.external = true
      type
    end

    private def create_multipart_property_type(property_schema : OpenAPI::OpenApiSchema, current_node : OpenAPI::OpenApiUrlTreeNode, http_method : String) : Nil
      type = if property_schema.ref
               resolve_type_for_schema(property_schema)
             elsif inline_object_schema?(property_schema)
               create_inline_request_body_model(property_schema, current_node, http_method)
             else
               resolve_type_for_schema(property_schema)
             end
      if code_type = type.as?(CodeDOM::CodeType)
        if definition = code_type.type_definition
          @multipart_properties_models << definition.name
        end
      end
    end

    private def supported_multipart_default?(schema : OpenAPI::OpenApiSchema) : Bool
      resolved = resolve_schema_for_multipart(schema)
      if Extensions::OpenApiSchemaExtensions.object?(resolved) && @structured_mime_types.contains?("application/json")
        return true
      end
      if primitive = Extensions::OpenApiSchemaExtensions.get_primitive_type(resolved, resolved.format)
        primitive_name = primitive.name.downcase
        return true if primitive_name == "binary" || primitive_name == "base64"
        return true if @structured_mime_types.contains?("text/plain")
      end
      false
    end

    private def resolve_schema_for_multipart(schema : OpenAPI::OpenApiSchema) : OpenAPI::OpenApiSchema
      return schema unless reference = schema.ref
      schema_name = reference.split('/').last
      @component_schemas[schema_name]? || @component_schemas[schema_name.split('.').last]? || schema
    end

    # ameba:disable Metrics/CyclomaticComplexity
    private def request_body_model_type(schema : OpenAPI::OpenApiSchema, current_node : OpenAPI::OpenApiUrlTreeNode, http_method : String) : CodeDOM::CodeTypeBase
      if target = unwrap_lonely_nullable_any_of(schema)
        return resolve_type_for_schema(target) || CodeDOM::CodeType.new(name: "object")
      end
      if ((one_of = schema.one_of) && !one_of.empty?) || ((any_of = schema.any_of) && !any_of.empty?)
        composed_name = "#{to_pascal_case(node_navigation_name(current_node))}RequestBody#{intersection_schema?(schema) ? "Intersection" : "Union"}"
        return create_composed_type(schema, composed_name)
      end
      return resolve_type_for_schema(schema) || CodeDOM::CodeType.new(name: "object") unless schema.ref.nil?
      if inline_object_schema?(schema)
        return create_inline_request_body_model(schema, current_node, http_method) || CodeDOM::CodeType.new(name: "object")
      end
      resolve_type_for_schema(schema) || CodeDOM::CodeType.new(name: "object")
    end

    private def create_inline_request_body_model(schema : OpenAPI::OpenApiSchema, current_node : OpenAPI::OpenApiUrlTreeNode, http_method : String) : CodeDOM::CodeType?
      models = @models_namespace
      return nil unless models
      class_name = "#{to_pascal_case(node_navigation_name(current_node))}#{http_method.downcase.capitalize}RequestBody"
      definition = model_definition(class_name)
      model = if definition.is_a?(CodeDOM::CodeClass)
                definition
              else
                remember_model_definition(create_model_class(models, schema, class_name)).as(CodeDOM::CodeClass)
              end
      type = CodeDOM::CodeType.new(name: class_name, namespace_name: @models_namespace_name)
      type.type_definition = model
      type
    end

    private def add_body_parameter(code_method : CodeDOM::CodeMethod, schema : OpenAPI::OpenApiSchema) : Nil
      body_param = CodeDOM::CodeParameter.new(name: "body")
      body_param.kind = CodeDOM::CodeParameterKind::RequestBody
      body_param.type = resolve_type_for_schema(schema)
      code_method.add_parameter(body_param)
    end

    private def add_error_mappings(
      operation : OpenAPI::OpenApiOperation,
      current_node : OpenAPI::OpenApiUrlTreeNode,
      code_method : CodeDOM::CodeMethod,
    ) : Nil
      return unless responses = operation.responses
      return if responses.empty?

      responses.each do |code, response|
        next unless error_response_code?(code)
        next unless schema = error_schema_from_response(response)

        error_type = resolve_type_for_schema(schema)
        add_error_mapping(code_method, code.upcase, error_type)
      end

      if default_response = responses["default"]?
        if schema = error_schema_from_response(default_response)
          error_type = resolve_type_for_schema(schema)
          add_error_mapping(code_method, "4XX", error_type) unless code_method.has_error_mapping_code?("4XX")
          add_error_mapping(code_method, "5XX", error_type) unless code_method.has_error_mapping_code?("5XX")
        end
      end
    end

    private def error_response_code?(code : String) : Bool
      code.matches?(/^[45]\d\d$/i) || code.matches?(/^[45]XX$/i)
    end

    private def add_error_mapping(code_method : CodeDOM::CodeMethod, code : String, error_type : CodeDOM::CodeType?) : Nil
      return unless error_type
      return if error_type.name == "object" || error_type.name == "Nil"

      if definition = error_type.type_definition.as?(CodeDOM::CodeClass)
        definition.kind = CodeDOM::CodeClassKind::ErrorModel
      end
      code_method.add_error_mapping(code, error_type)
    end

    private def error_schema_from_response(response : OpenAPI::OpenApiResponse) : OpenAPI::OpenApiSchema?
      resp = Extensions::OpenApiOperationExtensions.resolve_response_ref(response, @doc.try(&.components))
      if content = resp.content
        return Extensions::OpenApiOperationExtensions.valid_schema(content, @structured_mime_types)
      end
      resp.schema
    end

    private def content_type_from_body(body : OpenAPI::OpenApiRequestBody) : String?
      return nil if (content = body.content).nil? || content.empty?
      if selected = select_structured_mime_type(content.keys)
        return selected
      end
      content.keys.first?
    end

    private def response_content_type_from_operation(operation : OpenAPI::OpenApiOperation) : String
      return "application/json" if (responses = operation.responses).nil?

      success_code = responses.keys.find(&.starts_with?('2'))
      return "application/json" unless success_code

      response = responses[success_code]
      return "application/json" unless response

      if content = response.content
        if selected = select_structured_mime_type(content.keys)
          return selected
        end
        return content.keys.first unless content.empty?
      end

      "application/json"
    end

    private def select_structured_mime_type(content_types : Enumerable(String)) : String?
      candidates = content_types.to_a
      @structured_mime_types.entries.each do |entry|
        if selected = candidates.find do |candidate|
             parsed = StructuredMimeTypes.parse_entry(candidate)
             parsed ? parsed.key == entry.key : false
           end
          return selected
        end
      end
      nil
    end

    private def clean_symbol_name(schema_name : String) : String
      short = schema_name.split('.').last
      to_pascal_case(short)
    end

    private def map_type_definitions(root_ns : CodeDOM::CodeNamespace) : Nil
      unmapped = collect_unmapped_types(root_ns)
      return if unmapped.empty?

      unmapped.group_by(&.name).each do |type_name, types|
        definition = find_type_definition(root_ns, type_name)
        next unless definition
        types.each { |type| type.type_definition = definition } # ameba:disable Style/VerboseBlock
      end
    end

    # Kiota creates declarations on demand, then trims component models that
    # are unreachable from the generated request builders. We create component
    # declarations up front for simpler Crystal parsing, so perform the same
    # reachability pass after the CodeDOM is fully wired.
    private def trim_unused_models(root_ns : CodeDOM::CodeNamespace) : Nil
      models_ns = @models_namespace
      return unless models_ns

      model_definitions = {} of String => CodeDOM::CodeElement
      (models_ns.classes + models_ns.enums).each { |definition| model_definitions[definition.name] = definition }
      return if model_definitions.empty?
      derived_models_by_parent = Hash(String, Array(String)).new { |hash, key| hash[key] = [] of String }
      models_ns.classes.each do |model_class|
        parent_name = model_class.parent_class_name
        derived_models_by_parent[parent_name] << model_class.name unless parent_name.empty?
      end

      in_use = @webhook_models.dup
      @multipart_properties_models.each { |name| in_use << name }
      queue = in_use.to_a
      collect_request_executor_type_references(root_ns, models_ns, model_definitions, in_use, queue)
      queue_index = 0
      while name = queue[queue_index]?
        queue_index += 1
        definition = model_definitions[name]?
        next unless definition

        if klass = definition.as?(CodeDOM::CodeClass)
          add_model_reference(klass.parent_class_name, model_definitions, in_use, queue)
          collect_class_type_references(klass, model_definitions, in_use, queue)
          derived_models_by_parent[klass.name]?.try do |derived_names|
            derived_names.each { |derived_name| add_model_reference(derived_name, model_definitions, in_use, queue) }
          end
        end
      end

      (models_ns.classes + models_ns.enums).each do |model_definition|
        models_ns.remove_child_element(model_definition) unless in_use.includes?(model_definition.name)
      end
      models_ns.classes.each do |model_class|
        model_class.discriminator_mapping.reject! { |_, mapped_name| !in_use.includes?(mapped_name) }
      end
    end

    private def collect_request_executor_type_references(element : CodeDOM::CodeElement, models_ns : CodeDOM::CodeNamespace, definitions : Hash(String, CodeDOM::CodeElement), refs : Set(String), queue : Array(String)) : Nil
      if namespace = element.as?(CodeDOM::CodeNamespace)
        return if namespace == models_ns
        namespace.get_child_elements(inner_only: true).each { |child| collect_request_executor_type_references(child, models_ns, definitions, refs, queue) }
      elsif klass = element.as?(CodeDOM::CodeClass)
        return unless klass.kind == CodeDOM::CodeClassKind::RequestBuilder

        collect_query_parameter_class_references(klass, definitions, refs, queue)

        klass.methods.each do |method|
          next unless method.kind == CodeDOM::CodeMethodKind::RequestExecutor || method.kind == CodeDOM::CodeMethodKind::RequestGenerator
          collect_type_references(method.return_type, definitions, refs, queue) if method.kind == CodeDOM::CodeMethodKind::RequestExecutor
          method.parameters.each do |parameter|
            case parameter.kind
            when CodeDOM::CodeParameterKind::RequestBody
              collect_type_references(parameter.type, definitions, refs, queue)
            when CodeDOM::CodeParameterKind::RequestConfiguration
              if configuration = parameter.type.as?(CodeDOM::CodeType)
                if configuration_class = configuration.type_definition.as?(CodeDOM::CodeClass)
                  query_parameters = configuration_class.get_property_of_kind(CodeDOM::CodePropertyKind::QueryParameters)
                  collect_type_references(query_parameters.try(&.type), definitions, refs, queue)
                end
              end
            end
          end
          method.error_mappings.each_value { |error_type| collect_type_references(error_type, definitions, refs, queue) }
        end
      end
    end

    # Query parameter classes are nested beneath their request builder and no
    # longer appear through a generated configuration class. They are public
    # generated API, so their component model references must seed the same
    # bounded closure as executor return and body types.
    private def collect_query_parameter_class_references(
      request_builder : CodeDOM::CodeClass,
      definitions : Hash(String, CodeDOM::CodeElement),
      refs : Set(String),
      queue : Array(String),
    ) : Nil
      request_builder.get_child_elements(inner_only: true).each do |child|
        query_parameters = child.as?(CodeDOM::CodeClass)
        next unless query_parameters && query_parameters.kind == CodeDOM::CodeClassKind::QueryParameters

        collect_class_type_references(query_parameters, definitions, refs, queue)
      end
    end

    private def collect_class_type_references(klass : CodeDOM::CodeClass, definitions : Hash(String, CodeDOM::CodeElement)?, refs : Set(String), queue : Array(String)?) : Nil
      klass.properties.each { |property| collect_type_references(property.type, definitions, refs, queue) }
      klass.methods.each do |method|
        collect_type_references(method.return_type, definitions, refs, queue)
        method.parameters.each { |parameter| collect_type_references(parameter.type, definitions, refs, queue) }
        method.error_mappings.each_value { |error_type| collect_type_references(error_type, definitions, refs, queue) }
      end
      klass.get_child_elements(inner_only: true).each do |child|
        if indexer = child.as?(CodeDOM::CodeIndexer)
          collect_type_references(indexer.return_type, definitions, refs, queue)
        end
      end
    end

    private def collect_type_references(type : CodeDOM::CodeTypeBase?, definitions : Hash(String, CodeDOM::CodeElement)?, refs : Set(String), queue : Array(String)?) : Nil
      return unless type
      if composed = type.as?(CodeDOM::CodeComposedTypeBase)
        composed.types.each { |member| collect_type_references(member, definitions, refs, queue) }
        return
      end
      return unless code_type = type.as?(CodeDOM::CodeType)
      if definitions
        add_model_reference(code_type.name, definitions, refs, queue)
      else
        refs << code_type.name unless code_type.name.empty?
      end
      code_type.generic_type_parameter_values.each { |generic| collect_type_references(generic, definitions, refs, queue) }
    end

    private def add_model_reference(name : String, definitions : Hash(String, CodeDOM::CodeElement), refs : Set(String), queue : Array(String)?) : Nil
      return if name.empty? || !definitions.has_key?(name) || refs.includes?(name)
      refs << name
      queue.try(&.<< name)
    end

    private def find_type_definition(root_ns : CodeDOM::CodeNamespace, type_name : String) : CodeDOM::CodeElement?
      if definition = root_ns.find_child_by_name(type_name, find_in_child_elements: true)
        return definition if definition.is_a?(CodeDOM::ITypeDefinition)
      end
      pascal_name = to_pascal_case(type_name)
      if pascal_name != type_name
        if definition = root_ns.find_child_by_name(pascal_name, find_in_child_elements: true)
          return definition if definition.is_a?(CodeDOM::ITypeDefinition)
        end
      end
      nil
    end

    private def collect_unmapped_types(element : CodeDOM::CodeElement) : Array(CodeDOM::CodeType)
      result = [] of CodeDOM::CodeType

      if element.is_a?(CodeDOM::CodeType) && !element.external? && element.type_definition.nil?
        result << element
      end

      if element.is_a?(CodeDOM::CodeClass)
        element.properties.each do |prop|
          if pt = prop.type
            result.concat(collect_unmapped_types(pt))
          end
        end
        element.methods.each do |meth|
          if rt = meth.return_type
            result.concat(collect_unmapped_types(rt))
          end
        end
        element.get_child_elements(inner_only: true).each do |child|
          result.concat(collect_unmapped_types(child))
        end
      elsif element.is_a?(CodeDOM::CodeNamespace)
        element.get_child_elements(inner_only: true).each do |child|
          result.concat(collect_unmapped_types(child))
        end
      end

      result
    end

    private def to_pascal_case(name : String) : String
      name.gsub(/[^a-zA-Z0-9_\-. ]/, "").split(/[_\-. ]+/).reject(&.empty?).map { |part| part[0].upcase + part[1..] }.join
    end

    # Kiota cleans enum symbols before language refiners run. Reuse the same
    # leading-digit spelling used for path symbols so Crystal enum members are
    # valid identifiers while their serialization names retain the wire value.
    private def enum_option_name(value : String) : String
      to_pascal_case(Extensions::OpenApiUrlTreeNodeExtensions.cleanup_symbol_name(value))
    end
  end
end
