module OpenApiGenerator
  module Refiners
    CRYSTAL_RESERVED_NAMES = Set{
      "abstract", "alias", "as", "asm", "begin", "break", "case", "class",
      "def", "do", "else", "elsif", "end", "ensure", "enum", "extend",
      "false", "for", "fun", "if", "in", "include", "instance_sizeof",
      "lib", "macro", "module", "next", "nil", "of", "out", "pointerof",
      "private", "protected", "require", "rescue", "return", "sealed",
      "select", "self", "sizeof", "struct", "super", "then", "true", "typeof",
      "union", "unless", "until", "when", "while", "with", "yield",
    }

    CRYSTAL_STDLIB_NAMES = Set{
      "thread", "process", "file", "time", "string", "int32", "int64",
      "float32", "float64", "bool", "char", "array", "hash", "set",
      "channel", "mutex", "range", "regex", "exception", "socket",
    }

    TYPE_REPLACEMENTS = {
      "DateTimeOffset" => "Time",
      "Guid"           => "UUID",
      "DateOnly"       => "Time",
      "TimeOnly"       => "Time",
      "TimeSpan"       => "Time::Span",
      "ISODuration"    => "Time::Span",
      "binary"         => "Bytes",
      "base64"         => "Bytes",
      "base64url"      => "Bytes",
      "sbyte"          => "Int8",
      "byte"           => "UInt8",
      "integer"        => "Int32",
      "boolean"        => "Bool",
      "float"          => "Float64",
      "double"         => "Float64",
      "decimal"        => "Float64",
      "number"         => "Float64",
      "object"         => "JSON::Any",
      "void"           => "Nil",
    }

    class CrystalRefiner
      @client_ns_name : String = ""
      class_property? uses_backing_store : Bool = false

      def self.refine(root : CodeDOM::CodeNamespace) : Nil
        refiner = new(root)
        refiner.apply
      end

      def initialize(@root : CodeDOM::CodeNamespace)
        @client_ns_name = find_client_namespace_name(@root)
      end

      private def find_client_namespace_name(root : CodeDOM::CodeNamespace) : String
        root.namespaces.each do |child_ns|
          child_ns.classes.each do |klass|
            if klass.kind == CodeDOM::CodeClassKind::RequestBuilder && !klass.name.includes?("RequestBuilder")
              return child_ns.name
            end
          end
        end
        ""
      end

      def apply : Nil
        convert_composed_types_to_wrappers(@root)
        add_namespace_imports(@root)
        disambiguate_class_names(@root)
        replace_reserved_names(@root)
        replace_reserved_namespace_segments(@root)
        convert_property_names(@root)
        disambiguate_same_name_properties(@root)
        correct_core_types(@root)
        add_parent_class_to_error_classes(@root)
        disambiguate_error_model_message_properties(@root)
        deduplicate_error_mappings(@root)
        move_request_builder_properties_to_base_type(@root)
        add_query_parameter_mapper_methods(@root)
        add_backing_store_to_models(@root) if @@uses_backing_store
      end

      # Port of CommonLanguageRefiner.ConvertUnionTypesToWrapper with Crystal's
      # top-level model layout. Kiota keeps anyOf/oneOf in the CodeDOM until a
      # language refiner knows whether it needs a concrete wrapper. Crystal
      # needs one to serialize the value, but creating it here avoids recursively
      # flattening every nested intersection while the OpenAPI model is built.
      private def convert_composed_types_to_wrappers(current : CodeDOM::CodeNamespace) : Nil
        current.classes.dup.each do |klass|
          klass.properties.each do |property|
            if composed = property.type.as?(CodeDOM::CodeComposedTypeBase)
              property.type = convert_composed_type_to_wrapper(klass, composed)
            end
          end

          klass.methods.each do |method|
            if composed = method.return_type.as?(CodeDOM::CodeComposedTypeBase)
              method.return_type = convert_composed_type_to_wrapper(klass, composed)
            end
            method.parameters.each do |parameter|
              if composed = parameter.type.as?(CodeDOM::CodeComposedTypeBase)
                parameter.type = convert_composed_type_to_wrapper(klass, composed)
              end
            end
            method.error_mappings.each do |status, error_type|
              if composed = error_type.as?(CodeDOM::CodeComposedTypeBase)
                method.error_mappings[status] = convert_composed_type_to_wrapper(klass, composed)
              end
            end
          end

          klass.get_child_elements(inner_only: true).each do |child|
            next unless indexer = child.as?(CodeDOM::CodeIndexer)
            if composed = indexer.return_type.as?(CodeDOM::CodeComposedTypeBase)
              indexer.return_type = convert_composed_type_to_wrapper(klass, composed)
            end
          end
        end

        current.namespaces.each { |child_ns| convert_composed_types_to_wrappers(child_ns) }
      end

      private def convert_composed_type_to_wrapper(klass : CodeDOM::CodeClass, composed : CodeDOM::CodeComposedTypeBase) : CodeDOM::CodeType
        namespace = composed.target_namespace || klass.parent.as?(CodeDOM::CodeNamespace)
        raise "composed type #{composed.name} has no target namespace" unless namespace

        wrapper_name = composed.name
        if existing = namespace.find_child_by_name(wrapper_name, find_in_child_elements: false).as?(CodeDOM::CodeClass)
          if existing.original_composed_type
            return composed_wrapper_type(existing, composed)
          end
          wrapper_name = "#{wrapper_name}Wrapper"
        end

        if existing = namespace.find_child_by_name(wrapper_name, find_in_child_elements: false).as?(CodeDOM::CodeClass)
          if existing.original_composed_type
            return composed_wrapper_type(existing, composed)
          end
          raise "cannot create composed wrapper #{wrapper_name}: declaration already exists"
        end

        composed.name = wrapper_name
        wrapper = CodeDOM::CodeClass.new(name: wrapper_name)
        wrapper.kind = CodeDOM::CodeClassKind::Model
        wrapper.original_composed_type = composed
        composed.types.each do |member_type|
          property = CodeDOM::CodeProperty.new(name: member_type.name)
          property.kind = CodeDOM::CodePropertyKind::Custom
          property.type = member_type.clone
          wrapper.add_property(property)
        end
        namespace.add_class(wrapper)
        composed_wrapper_type(wrapper, composed)
      end

      private def composed_wrapper_type(wrapper : CodeDOM::CodeClass, composed : CodeDOM::CodeComposedTypeBase) : CodeDOM::CodeType
        type = CodeDOM::CodeType.new(name: wrapper.name)
        type.type_definition = wrapper
        type.collection_kind = composed.collection_kind
        type.nullable = composed.nullable?
        type.action_of = composed.action_of
        type
      end

      # Port of RubyRefiner.AddNamespaceModuleImports.
      # Sets module_wrappers on CodeClass elements and namespace_name on CodeType
      # references so the renderer can generate module-blocks and namespace-qualified types.
      private def add_namespace_imports(current : CodeDOM::CodeNamespace) : Nil
        current.classes.each do |klass|
          set_module_wrappers(klass, current)
          set_type_namespaces(klass, current)
          klass.get_child_elements(inner_only: true).each do |child|
            next unless child.is_a?(CodeDOM::CodeClass)

            set_module_wrappers(child, current)
            set_type_namespaces(child, current)
          end
        end

        current.namespaces.each do |child_ns|
          add_namespace_imports(child_ns)
        end
      end

      private def set_module_wrappers(klass : CodeDOM::CodeClass, ns : CodeDOM::CodeNamespace) : Nil
        ns_name = ns.name
        return if ns_name.empty?

        segments = ns_name.split('.', remove_empty: true)

        if !segments.empty? && segments[0] == @client_ns_name
          segments = segments[1..]
        end

        return if segments.empty?

        klass.module_wrappers = segments.map { |segment| to_pascal_case(segment) }
      end

      # ameba:disable Metrics/CyclomaticComplexity
      private def set_type_namespaces(klass : CodeDOM::CodeClass, ns : CodeDOM::CodeNamespace) : Nil
        current_ns = ns.name

        klass.properties.each do |property|
          next unless property_type = property.type.as?(CodeDOM::CodeType)
          next unless property_type.namespace_name.empty?

          target_ns = resolve_type_namespace(property_type, current_ns)
          property_type.namespace_name = target_ns if target_ns
        end

        klass.methods.each do |meth|
          if (return_type = meth.return_type.as?(CodeDOM::CodeType)) && return_type.namespace_name.empty?
            target_ns = resolve_type_namespace(return_type, current_ns)
            return_type.namespace_name = target_ns if target_ns
          end
          meth.parameters.each do |parameter|
            if (parameter_type = parameter.type.as?(CodeDOM::CodeType)) && parameter_type.namespace_name.empty?
              target_ns = resolve_type_namespace(parameter_type, current_ns)
              parameter_type.namespace_name = target_ns if target_ns
            end
          end
          meth.error_mappings.each_value do |error_type|
            next unless error_type = error_type.as?(CodeDOM::CodeType)
            next unless error_type.namespace_name.empty?
            target_ns = resolve_type_namespace(error_type, current_ns)
            error_type.namespace_name = target_ns if target_ns
          end
        end
      end

      private def resolve_type_namespace(type : CodeDOM::CodeType, current_ns : String) : String?
        return nil if type.name.empty?
        return nil if primitives.includes?(type.name.downcase)

        if type_def = type.type_definition
          if parent = type_def.parent
            if parent.is_a?(CodeDOM::CodeNamespace)
              namespace_name = parent.as(CodeDOM::CodeNamespace).name
              return namespace_name unless namespace_name.empty?
            end
          end
        end

        target = find_class_in_namespaces(type.name, @root)
        return nil unless target

        type.type_definition = target unless type.type_definition

        target_ns_name = if (p = target.parent) && p.is_a?(CodeDOM::CodeNamespace)
                           p.as(CodeDOM::CodeNamespace).name
                         else
                           ""
                         end

        target_ns_name.empty? ? nil : target_ns_name
      end

      private def find_class_in_namespaces(name : String, ns : CodeDOM::CodeNamespace) : CodeDOM::CodeElement?
        children = ns.get_child_elements(inner_only: true)
        children.each do |child|
          if child.is_a?(CodeDOM::ITypeDefinition) && child.name == name
            return child
          elsif child.is_a?(CodeDOM::CodeNamespace)
            if found = find_class_in_namespaces(name, child)
              return found
            end
          end
        end
        nil
      end

      private def primitives
        {"string", "integer", "int32", "int64", "number", "float64", "boolean", "bool", "nil", "void", "object", "array", "bytes", "multipartbody"}
      end

      private def to_pascal_case(str : String) : String
        str.split('_').map { |part| part.empty? ? part : part[0].upcase + part[1..] }.join
      end

      private def move_request_builder_properties_to_base_type(current : CodeDOM::CodeNamespace) : Nil
        current.classes.each do |klass|
          next unless klass.kind == CodeDOM::CodeClassKind::RequestBuilder
          next if klass.name == "BaseRequestBuilder"

          if @root.classes.none? { |base_klass| base_klass.name == "BaseRequestBuilder" }
            create_base_request_builder(@root)
          end

          is_root_client = current.name == @client_ns_name
          next if is_root_client

          klass.parent_class_name = "BaseRequestBuilder"
          klass.remove_properties_of_kind(
            CodeDOM::CodePropertyKind::PathParameters,
            CodeDOM::CodePropertyKind::RequestAdapter,
          )
        end

        current.namespaces.each do |child_namespace|
          move_request_builder_properties_to_base_type(child_namespace)
        end
      end

      private def create_base_request_builder(ns : CodeDOM::CodeNamespace) : CodeDOM::CodeClass
        base = CodeDOM::CodeClass.new(name: "BaseRequestBuilder")

        pp = CodeDOM::CodeProperty.new(name: "path_parameters", kind: CodeDOM::CodePropertyKind::PathParameters)
        base.add_property(pp)
        rd = CodeDOM::CodeProperty.new(name: "request_adapter", kind: CodeDOM::CodePropertyKind::RequestAdapter)
        base.add_property(rd)

        ns.add_class(base)
        base
      end

      private def deduplicate_error_mappings(current : CodeDOM::CodeNamespace) : Nil
        current.classes.each do |klass|
          klass.methods.each do |method|
            method.deduplicate_error_mappings
          end
        end

        current.namespaces.each do |child_ns|
          deduplicate_error_mappings(child_ns)
        end
      end

      private def add_parent_class_to_error_classes(current : CodeDOM::CodeNamespace) : Nil
        current.classes.each do |klass|
          if klass.kind == CodeDOM::CodeClassKind::ErrorModel
            klass.parent_class_name = "ApiError"
          end
        end

        current.namespaces.each do |child_ns|
          add_parent_class_to_error_classes(child_ns)
        end
      end

      # Crystal's Exception already owns a nullable `message` instance variable.
      # Error models inherit ApiError (and therefore Exception), so preserve the
      # OpenAPI wire name while giving the generated property a non-conflicting
      # Crystal identifier.
      private def disambiguate_error_model_message_properties(current : CodeDOM::CodeNamespace) : Nil
        current.classes.each do |klass|
          next unless klass.kind == CodeDOM::CodeClassKind::ErrorModel

          klass.properties.each do |property|
            next unless property.name == "message"

            property.serialization_name = "message" if property.serialization_name.empty?
            property.name = "error_message"
          end
        end

        current.namespaces.each do |child_ns|
          disambiguate_error_model_message_properties(child_ns)
        end
      end

      private def correct_core_types(current : CodeDOM::CodeNamespace) : Nil
        current.classes.each do |klass|
          correct_class_core_types(klass)
        end

        current.enums.each do |_enum|
          # enums don't have type references to correct
        end

        current.namespaces.each do |child_ns|
          correct_core_types(child_ns)
        end
      end

      private def correct_class_core_types(klass : CodeDOM::CodeClass) : Nil
        klass.properties.each do |prop|
          correct_code_type(prop.type.as?(CodeDOM::CodeType))
        end

        klass.methods.each do |method|
          correct_code_type(method.return_type.as?(CodeDOM::CodeType))
          method.parameters.each do |param|
            correct_code_type(param.type.as?(CodeDOM::CodeType))
          end
        end

        klass.get_child_elements(inner_only: true).each do |child|
          correct_class_core_types(child) if child.is_a?(CodeDOM::CodeClass)
        end
      end

      private def correct_code_type(type : CodeDOM::CodeType?) : Nil
        return unless type
        return if type.name.empty?

        if replacement = TYPE_REPLACEMENTS[type.name]?
          type.replace_reference_name(replacement)
        end

        type.generic_type_parameter_values.each do |gen_type|
          correct_code_type(gen_type)
        end
      end

      private def add_query_parameter_mapper_methods(current : CodeDOM::CodeNamespace) : Nil
        current.classes.each do |klass|
          next unless klass.kind == CodeDOM::CodeClassKind::QueryParameters

          has_escaped = klass.properties.any? { |prop|
            prop.kind == CodeDOM::CodePropertyKind::QueryParameter &&
              !prop.serialization_name.empty? &&
              prop.serialization_name != prop.name
          }
          next unless has_escaped

          next if klass.methods.any? { |method| method.kind == CodeDOM::CodeMethodKind::QueryParametersMapper }

          method = CodeDOM::CodeMethod.new(name: "query_parameters_mapper", kind: CodeDOM::CodeMethodKind::QueryParametersMapper)
          param = CodeDOM::CodeParameter.new(name: "original_name", kind: CodeDOM::CodeParameterKind::QueryParametersMapperParameter)
          param.type = CodeDOM::CodeType.new(name: "String")
          method.add_parameter(param)
          method.parent = klass
          klass.add_method(method)
        end

        current.namespaces.each do |child_ns|
          add_query_parameter_mapper_methods(child_ns)
        end
      end

      private def convert_property_names(current : CodeDOM::CodeNamespace) : Nil
        current.classes.each do |klass|
          klass.properties.each do |prop|
            next if prop.kind == CodeDOM::CodePropertyKind::PathParameters
            next if prop.kind == CodeDOM::CodePropertyKind::RequestAdapter
            next if prop.kind == CodeDOM::CodePropertyKind::UrlTemplate

            snake = to_snake_case(prop.name)
            if snake != prop.name
              prop.serialization_name = prop.name if prop.serialization_name.empty?
              prop.name = snake
            end
          end
        end

        current.namespaces.each do |child_ns|
          convert_property_names(child_ns)
        end
      end

      private def to_snake_case(name : String) : String
        return name if name.empty?

        result = name.gsub(/([A-Z]+)([A-Z][a-z])/) { |_, regex_md| "#{regex_md[1].downcase}_#{regex_md[2]}" }
        result = result.gsub(/([a-z\d])([A-Z])/) { |_, regex_md| "#{regex_md[1]}_#{regex_md[2].downcase}" }
        result.downcase
      end

      private def replace_reserved_names(current : CodeDOM::CodeNamespace) : Nil
        renames = {} of String => String
        collect_reserved_renames(current, renames)
        unless renames.empty?
          @root.update_references_to_renamed_classes(renames)
        end
      end

      private def collect_reserved_renames(current : CodeDOM::CodeNamespace, renames : Hash(String, String)) : Nil
        current.classes.each do |klass|
          if escaped = escaped_name_for(klass.name)
            renames[klass.name] = escaped
            klass.name = escaped
          end
          klass.properties.each do |prop|
            if escaped = escaped_name_for(prop.name)
              if prop.responds_to?(:serialization_name=)
                prop.serialization_name = prop.name if prop.serialization_name.empty?
              end
              prop.name = escaped
            end
          end
        end

        current.enums.each do |enum_def|
          if escaped = escaped_name_for(enum_def.name)
            renames[enum_def.name] = escaped
            enum_def.name = escaped
          end
        end

        current.namespaces.each do |child_ns|
          collect_reserved_renames(child_ns, renames)
        end
      end

      private def escaped_name_for(name : String) : String?
        return nil if name.empty?
        if CRYSTAL_RESERVED_NAMES.includes?(name.downcase)
          "#{name}_escaped"
        end
      end

      private def escape_reserved_name(element : CodeDOM::CodeElement) : Nil
        return unless element.responds_to?(:name) && element.responds_to?(:name=)

        name = element.name
        return if name.empty?

        if CRYSTAL_RESERVED_NAMES.includes?(name.downcase)
          if element.responds_to?(:serialization_name=)
            element.serialization_name = name
          end
          element.name = "#{name}_escaped"
        end
      end

      private def replace_reserved_namespace_segments(current : CodeDOM::CodeNamespace) : Nil
        current.namespaces.each do |namespace|
          if CRYSTAL_RESERVED_NAMES.includes?(namespace.name.downcase)
            namespace.name = "#{namespace.name}_namespace"
          end
          replace_reserved_namespace_segments(namespace)
        end
      end

      private def disambiguate_class_names(current : CodeDOM::CodeNamespace) : Nil
        current.classes.each do |klass|
          next unless klass.kind == CodeDOM::CodeClassKind::Model
          if CRYSTAL_STDLIB_NAMES.includes?(klass.name.downcase)
            old_name = klass.name
            klass.name = "#{klass.name}Object"
            update_type_references(current.root_namespace, old_name, klass.name)
          end
        end
        current.namespaces.each do |child_namespace|
          disambiguate_class_names(child_namespace)
        end
      end

      private def update_type_references(ns : CodeDOM::CodeNamespace, old_name : String, new_name : String) : Nil
        ns.classes.each do |klass|
          update_type_in_properties(klass, old_name, new_name)
          update_type_in_methods(klass, old_name, new_name)
          klass.get_child_elements(inner_only: true).each do |element|
            if element.is_a?(CodeDOM::CodeIndexer)
              if rt = element.return_type
                update_type(rt.as?(CodeDOM::CodeType), old_name, new_name)
              end
            end
          end
        end
        ns.namespaces.each do |child_namespace|
          update_type_references(child_namespace, old_name, new_name)
        end
      end

      private def update_type_in_properties(klass : CodeDOM::CodeClass, old_name : String, new_name : String) : Nil
        klass.properties.each do |prop|
          update_type(prop.type.as?(CodeDOM::CodeType), old_name, new_name)
        end
      end

      private def update_type_in_methods(klass : CodeDOM::CodeClass, old_name : String, new_name : String) : Nil
        klass.methods.each do |meth|
          update_type(meth.return_type.as?(CodeDOM::CodeType), old_name, new_name)
        end
      end

      private def update_type(type : CodeDOM::CodeType?, old_name : String, new_name : String) : Nil
        return unless type
        if type.name == old_name
          type.name = new_name
        end
        type.generic_type_parameter_values.each do |gen_type|
          update_type(gen_type, old_name, new_name)
        end
      end

      private def disambiguate_same_name_properties(current : CodeDOM::CodeNamespace) : Nil
        current.classes.each do |klass|
          klass_name = klass.name.downcase
          klass.properties.each do |prop|
            next if prop.kind == CodeDOM::CodePropertyKind::PathParameters || prop.kind == CodeDOM::CodePropertyKind::RequestAdapter
            next if prop.kind == CodeDOM::CodePropertyKind::UrlTemplate || prop.kind == CodeDOM::CodePropertyKind::BackingStore
            if prop.name.downcase == klass_name
              prop.serialization_name = prop.name if prop.serialization_name.empty?
              prop.name = "#{prop.name}_prop"
            end
          end
        end
        current.namespaces.each do |child_ns|
          disambiguate_same_name_properties(child_ns)
        end
      end

      private def add_backing_store_to_models(current : CodeDOM::CodeNamespace) : Nil
        current.classes.each do |klass|
          next unless klass.kind == CodeDOM::CodeClassKind::Model
          next if klass.get_property_of_kind(CodeDOM::CodePropertyKind::BackingStore)

          backing_store_prop = CodeDOM::CodeProperty.new(name: "backing_store", kind: CodeDOM::CodePropertyKind::BackingStore)
          klass.add_property(backing_store_prop)

          impl_type = CodeDOM::CodeType.new(name: "BackedModel")
          impl_type.external = true
          klass.start_block.add_implements(impl_type)
        end

        current.namespaces.each do |child_ns|
          add_backing_store_to_models(child_ns)
        end
      end
    end
  end
end
