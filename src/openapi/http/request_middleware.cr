module OpenApi
  module Http
    # Observes the transport lifecycle without coupling the runtime to an
    # OpenTelemetry implementation.
    module RequestTelemetry
      abstract def request_started(method : String, url : String)
      abstract def response_received(status_code : Int32, body_size : Int32)
      abstract def request_failed(error : Exception)
    end

    module RequestMiddleware
      abstract def next_adapter : RequestAdapter
    end
  end
end
