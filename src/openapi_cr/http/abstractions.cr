module OpenapiCr
  module Http
    struct RequestInfo
      def initialize(
        @http_method : String = "",
        @url_template : String = "",
        @path_parameters : Hash(String, String) = {} of String => String,
        @query_parameters : Hash(String, String)? = nil,
        @headers : Hash(String, String)? = nil,
        @body : Bytes? = nil,
        @options : Array(RequestOption) = [] of RequestOption,
      )
      end

      getter http_method : String
      getter url_template : String
      getter path_parameters : Hash(String, String)
      getter query_parameters : Hash(String, String)?
      getter headers : Hash(String, String)?
      getter body : Bytes?
      getter options : Array(RequestOption)
    end

    struct RequestOption
      property key : String
      property value : String

      def initialize(@key : String, @value : String)
      end
    end

    struct RequestConfiguration
      property headers : Hash(String, String)?
      property query_parameters : Parsable?
      property options : Array(RequestOption)?
    end

    alias ErrorMappings = Hash(String, Parsable.class)

    module RequestAdapter
      abstract def send(request_info : RequestInfo, type : T.class, error_mappings : ErrorMappings) : Channel forall T
      abstract def send_collection(request_info : RequestInfo, type : T.class, error_mappings : ErrorMappings) : Channel forall T
      abstract def send_no_content(request_info : RequestInfo, error_mappings : ErrorMappings) : Channel
      abstract def send_primitive(request_info : RequestInfo, primitive_type : String, error_mappings : ErrorMappings) : Channel
      abstract def serialization_writer_factory : SerializationWriterFactory
      abstract def parse_node_factory : ParseNodeFactory
      abstract def base_url : String
      abstract def base_url=(value : String)
      abstract def enable_backing_store(backing_store : BackingStore)
    end

    module SerializationWriter
      abstract def write_string_value(key : String, value : String?)
      abstract def write_bool_value(key : String, value : Bool?)
      abstract def write_int32_value(key : String, value : Int32?)
      abstract def write_int64_value(key : String, value : Int64?)
      abstract def write_float64_value(key : String, value : Float64?)
      abstract def write_time_value(key : String, value : Time?)
      abstract def write_byte_array_value(key : String, value : Bytes?)
      abstract def write_object_value(key : String, value : Parsable?)
      abstract def write_collection_of_object_values(key : String, values : Array(Parsable))
      abstract def write_any_value(key : String, value : JSON::Any?)
      abstract def content : Bytes
      abstract def close
    end

    module SerializationWriterFactory
      abstract def get_serialization_writer(content_type : String) : SerializationWriter
    end

    module ParseNode
      # Kiota upstream naming
      abstract def get_string_value : String?
      abstract def get_bool_value : Bool?
      abstract def get_int32_value : Int32?
      abstract def get_int64_value : Int64?
      abstract def get_float64_value : Float64?
      abstract def get_time_value : Time?
      abstract def get_byte_array_value : Bytes?
      abstract def get_object_value(type : T.class) : T forall T
      abstract def get_collection_of_object_values(type : T.class) : Array(T) forall T
      abstract def get_collection_of_primitive_values(primitive_type : String) : Array(::Union(String | Int32 | Int64 | Float64 | Bool))
      abstract def get_child_node(key : String) : ParseNode
    end

    module ParseNodeFactory
      abstract def get_parse_node(content_type : String, content : Bytes) : ParseNode
    end

    module Parsable
      abstract def get_field_deserializers : Hash(String, Proc(ParseNode, Nil))
      abstract def serialize(writer : SerializationWriter)
    end

    module AdditionalDataHolder
      abstract def additional_data : Hash(String, JSON::Any)
      abstract def additional_data=(value : Hash(String, JSON::Any))
    end

    module BackingStore
      abstract def get(key : String) : T? forall T
      abstract def set(key : String, value : T) : Nil forall T
      abstract def enumerate_keys : Array(String)
      abstract def changed_values : Hash(String, JSON::Any)
      abstract def return_only_changed_values? : Bool
      abstract def return_only_changed_values=(value : Bool)
    end

    module AuthenticationProvider
      abstract def authenticate_request(request_info : RequestInfo, additional_auth_context : Hash(String, String) = {} of String => String)
    end

    module PagingService
      abstract def get_paged_data(page_link : PageLinkInfo, all : Bool = false) : Channel(Array(Parsable))
    end

    struct PageLinkInfo
      property request_info : RequestInfo
      property item_name : String
      property next_link_name : String

      def initialize(@request_info : RequestInfo, @item_name : String, @next_link_name : String)
      end
    end

    module RequestMiddleware
      abstract def next_adapter : RequestAdapter
    end
  end
end
