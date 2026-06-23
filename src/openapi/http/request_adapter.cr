module OpenApi
  module Http
    alias ParsableFactory = Proc(ParseNode, Parsable)
    alias ErrorMappings = Hash(String, Object.class)

    module RequestAdapter
      abstract def send(request_info : RequestInfo, type : T.class, error_mappings : Hash(String, Object.class) = {} of String => Object.class) : Channel forall T
      abstract def send_collection(request_info : RequestInfo, type : T.class, error_mappings : Hash(String, Object.class) = {} of String => Object.class) : Channel forall T
      abstract def send_no_content(request_info : RequestInfo, error_mappings : Hash(String, Object.class) = {} of String => Object.class) : Channel(Nil)
      abstract def send_primitive(request_info : RequestInfo, primitive_type : String, error_mappings : Hash(String, Object.class) = {} of String => Object.class) : Channel(Nil)
      abstract def send_stream(request_info : RequestInfo, error_mappings : Hash(String, Object.class) = {} of String => Object.class) : Channel(IO)
      abstract def serialization_writer_factory : SerializationWriterFactory
      abstract def parse_node_factory : ParseNodeFactory
      abstract def base_url : String
      abstract def base_url=(value : String)
      abstract def enable_backing_store(backing_store_factory : BackingStoreFactoryProc)
    end
  end
end
