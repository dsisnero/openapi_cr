module OpenapiGenerator
  module CodeDOM
    enum CodeMethodKind
      Custom
      IndexerBackwardCompatibility
      RequestExecutor
      RequestGenerator
      Serializer
      Deserializer
      Constructor
      Getter
      Setter
      ClientConstructor
      RequestBuilderBackwardCompatibility
      RequestBuilderWithParameters
      RawUrlConstructor
      CommandBuilder
      Factory
      QueryParametersMapper
      ComposedTypeMarker
      RawUrlBuilder
      ErrorMessageOverride
    end

    enum HttpMethod
      Get
      Post
      Patch
      Put
      Delete
      Options
      Connect
      Head
      Trace
    end
  end
end
