module Openapi
  module Http
    alias ErrorMappings = Hash(String, Parsable.class)
    alias ParsableFactory = Proc(ParseNode, Parsable)

    module RequestAdapter
      abstract def send(request_info : RequestInfo, type : T.class, error_mappings : ErrorMappings) : Channel forall T
      abstract def send_collection(request_info : RequestInfo, type : T.class, error_mappings : ErrorMappings) : Channel forall T
      abstract def send_no_content(request_info : RequestInfo, error_mappings : ErrorMappings) : Channel
      abstract def send_primitive(request_info : RequestInfo, primitive_type : String, error_mappings : ErrorMappings) : Channel
      abstract def send_stream(request_info : RequestInfo, error_mappings : ErrorMappings) : Channel
      abstract def serialization_writer_factory : SerializationWriterFactory
      abstract def parse_node_factory : ParseNodeFactory
      abstract def base_url : String
      abstract def base_url=(value : String)
      abstract def enable_backing_store(backing_store : BackingStore)
    end
  end
end
