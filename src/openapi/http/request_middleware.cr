module OpenApi
  module Http
    module RequestMiddleware
      abstract def next_adapter : RequestAdapter
    end
  end
end
