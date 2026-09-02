require "../spec_helper"

include OpenApiGenerator
include OpenApiGenerator::Codegen

def write_to_string(element : CodeDOM::CodeElement) : String
  io = IO::Memory.new
  writer = LanguageWriter.new(io)
  renderer = CodeRenderer.new("/tmp")
  renderer.write_element(element, writer)
  io.to_s
end

def write_property(name : String, type_name : String, kind : CodeDOM::CodePropertyKind = CodeDOM::CodePropertyKind::Custom) : String
  prop = CodeDOM::CodeProperty.new(name: name, kind: kind)
  prop.type = CodeDOM::CodeType.new(name: type_name)
  write_to_string(prop)
end

describe PropertyWriter do
  it "writes multi-line description as separate comment lines" do
    prop = CodeDOM::CodeProperty.new(name: "merge_commit_message")
    prop.type = CodeDOM::CodeType.new(name: "string")
    prop.documentation.description_template = "The default value.\n- PR_TITLE - default to the pull request's title.\n- BLANK - default to a blank commit message."

    output = write_to_string(prop)
    output.should contain("# The default value.")
    output.should contain("# - PR_TITLE - default to the pull request's title.")
    output.should contain("# - BLANK - default to a blank commit message.")
    output.should contain("property merge_commit_message : String")
    output.should_not contain("pull request's title.\nproperty") # no raw text before property
  end

  it "writes a property with type annotation" do
    output = write_property("name", "String")
    output.should eq("property name : String\n")
  end

  it "writes a property with Int32 type" do
    output = write_property("age", "integer")
    output.should eq("property age : Int32\n")
  end

  it "writes a property with Bool type" do
    output = write_property("active", "boolean")
    output.should eq("property active : Bool\n")
  end

  it "writes a request builder property as lazy method" do
    output = write_property("users", "UsersRequestBuilder", CodeDOM::CodePropertyKind::RequestBuilder)
    output.should contain("def users : UsersRequestBuilder")
    output.should contain("UsersRequestBuilder.new(@path_parameters, @request_adapter)")
  end

  it "sanitizes OData request-builder property names" do
    output = write_property("$count", "CountRequestBuilder", CodeDOM::CodePropertyKind::RequestBuilder)

    output.should contain("def count")
    output.should_not contain("$count")
  end
end

describe MethodWriter do
  it "writes an operation external-documentation link as a Crystal comment" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    meth.documentation.documentation_label = "API reference"
    meth.documentation.documentation_link = "https://example.com/docs/users"

    output = write_to_string(meth)

    output.should contain("# [API reference](https://example.com/docs/users)")
  end

  it "writes a Crystal deprecation annotation" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    deprecation = CodeDOM::DeprecationInformation.new
    deprecation.is_deprecated = true
    deprecation.description = "Use the replacement endpoint."
    meth.deprecation = deprecation

    output = write_to_string(meth)
    output.should start_with(%(@[Deprecated("Use the replacement endpoint.")]))
  end

  it "writes a method with Channel return type" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    output = write_to_string(meth)
    output.should contain("def get(request_configuration")
    output.should contain("Channel(User)")
    output.should contain("@request_adapter.send(request_info, User)")
    output.should contain("end")
  end

  it "uses the adapter's Success result for no-content operations" do
    meth = CodeDOM::CodeMethod.new(name: "delete", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "Nil")

    output = write_to_string(meth)

    output.should contain("def delete(request_configuration : RequestConfiguration? = nil) : Channel(Success)")
    output.should contain("@request_adapter.send_no_content(request_info)")
  end

  it "writes a method with parameters" do
    meth = CodeDOM::CodeMethod.new(name: "post", kind: CodeDOM::CodeMethodKind::RequestGenerator)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    param = CodeDOM::CodeParameter.new(name: "body")
    param.type = CodeDOM::CodeType.new(name: "CreateUserRequest")
    meth.add_parameter(param)
    output = write_to_string(meth)
    output.should contain("def post(body : CreateUserRequest, request_configuration")
    output.should contain("Channel(User)")
  end

  it "writes request_adapter.send call in method body" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    output = write_to_string(meth)
    output.should contain("@request_adapter.send(request_info, User)")
  end

  it "writes to_*_request_information private method" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    output = write_to_string(meth)
    output.should contain("private def to_get_request_information")
    output.should contain("RequestInfo.new(")
    output.should contain("http_method:")
    output.should contain("path_parameters: @path_parameters")
  end

  it "uses all accepted response types for the Accept header" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    meth.add_accepted_response_types(["application/json", "text/plain"])

    output = write_to_string(meth)

    output.should contain(%(request_info.add_header("Accept", "application/json, text/plain")))
  end

  it "serializes request body onto RequestInfo" do
    meth = CodeDOM::CodeMethod.new(name: "post", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "Nil")
    body_param = CodeDOM::CodeParameter.new(name: "body", kind: CodeDOM::CodeParameterKind::RequestBody)
    body_param.type = CodeDOM::CodeType.new(name: "object")
    meth.add_parameter(body_param)
    output = write_to_string(meth)

    output.should contain("request_info.body = body.to_json.to_slice")
  end

  it "emits error mappings with factory procs" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")

    error_type = CodeDOM::CodeType.new(name: "NotFoundError")
    meth.error_mappings["404"] = error_type

    output = write_to_string(meth)

    output.should contain(%(error_mappings: {"404" => ->(body : String) { NotFoundError.from_json(body).as(OpenApi::Http::ApiError) }}))
  end

  it "emits multiple error mappings with factory procs" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")

    meth.error_mappings["401"] = CodeDOM::CodeType.new(name: "BasicError")
    meth.error_mappings["4XX"] = CodeDOM::CodeType.new(name: "BasicError")

    output = write_to_string(meth)

    output.should contain(%(error_mappings: {"401" => ->(body : String) { BasicError.from_json(body).as(OpenApi::Http::ApiError) }, "4XX" => ->(body : String) { BasicError.from_json(body).as(OpenApi::Http::ApiError) }}))
  end

  it "omits error mappings when none exist" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")
    output = write_to_string(meth)

    output.should_not contain("error_mappings")
  end

  it "passes error mappings to send_no_content for void methods" do
    meth = CodeDOM::CodeMethod.new(name: "delete", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "Nil")
    meth.error_mappings["404"] = CodeDOM::CodeType.new(name: "BasicError")

    output = write_to_string(meth)

    output.should contain(%(send_no_content(request_info, error_mappings: {"404" => ->(body : String) { BasicError.from_json(body).as(OpenApi::Http::ApiError) }})))
  end

  it "emits error mappings with mixed error types using factory procs" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.return_type = CodeDOM::CodeType.new(name: "User")

    meth.error_mappings["401"] = CodeDOM::CodeType.new(name: "BasicError")
    meth.error_mappings["422"] = CodeDOM::CodeType.new(name: "ValidationError")

    output = write_to_string(meth)

    output.should contain(%(error_mappings: {"401" => ->(body : String) { BasicError.from_json(body).as(OpenApi::Http::ApiError) }, "422" => ->(body : String) { ValidationError.from_json(body).as(OpenApi::Http::ApiError) }}))
  end
end

describe ConstructorWriter do
  it "writes an initialize method with ivar capture" do
    klass = CodeDOM::CodeClass.new(name: "UsersRequestBuilder")
    output = write_to_string(klass)
    output.should contain("class UsersRequestBuilder")
    output.should contain("def initialize")
    output.should contain("end")
  end

  it "writes request adapter parameter" do
    klass = CodeDOM::CodeClass.new(name: "MyBuilder")
    output = write_to_string(klass)
    output.should contain("request_adapter : RequestAdapter")
  end

  it "writes keyword initialize with closing paren" do
    klass = CodeDOM::CodeClass.new(name: "User")
    klass.kind = CodeDOM::CodeClassKind::Model
    name_prop = CodeDOM::CodeProperty.new(name: "name")
    name_prop.type = CodeDOM::CodeType.new(name: "string")
    klass.add_property(name_prop)
    email_prop = CodeDOM::CodeProperty.new(name: "email")
    email_prop.type = CodeDOM::CodeType.new(name: "string")
    klass.add_property(email_prop)

    output = write_to_string(klass)
    output.should contain("def initialize(")
    output.should_not match(/def initialize\([^)]*end/)
    output.should match(/\)\s*\n\s*end/)
  end

  it "writes keyword initialize with Complex collection property" do
    klass = CodeDOM::CodeClass.new(name: "PetCollectionResponse")
    klass.kind = CodeDOM::CodeClassKind::Model
    value_prop = CodeDOM::CodeProperty.new(name: "value")
    ct = CodeDOM::CodeType.new(name: "array")
    ct.collection_kind = CodeDOM::CodeTypeCollectionKind::Complex
    ct.add_generic_type_parameter_value(CodeDOM::CodeType.new(name: "Pet"))
    value_prop.type = ct
    klass.add_property(value_prop)

    output = write_to_string(klass)
    output.should contain("property value : Array(Pet)")
    output.should_not contain("Array(JSON::Any)")
    output.should contain("@value : Array(Pet) | Nil")
  end

  it "writes query parameters mapper method" do
    klass = CodeDOM::CodeClass.new(name: "QueryParams")
    klass.kind = CodeDOM::CodeClassKind::QueryParameters

    p1 = CodeDOM::CodeProperty.new(name: "select", kind: CodeDOM::CodePropertyKind::QueryParameter)
    p1.serialization_name = "%24select"
    p1.type = CodeDOM::CodeType.new(name: "string")
    klass.add_property(p1)

    p2 = CodeDOM::CodeProperty.new(name: "expand", kind: CodeDOM::CodePropertyKind::QueryParameter)
    p2.serialization_name = "%24expand"
    p2.type = CodeDOM::CodeType.new(name: "string")
    klass.add_property(p2)

    p3 = CodeDOM::CodeProperty.new(name: "filter", kind: CodeDOM::CodePropertyKind::QueryParameter)
    p3.serialization_name = "%24filter"
    p3.type = CodeDOM::CodeType.new(name: "string")
    klass.add_property(p3)

    meth = CodeDOM::CodeMethod.new(name: "query_parameters_mapper", kind: CodeDOM::CodeMethodKind::QueryParametersMapper)
    param = CodeDOM::CodeParameter.new(name: "original_name")
    param.kind = CodeDOM::CodeParameterKind::QueryParametersMapperParameter
    param.type = CodeDOM::CodeType.new(name: "String")
    meth.add_parameter(param)
    meth.parent = klass
    klass.add_method(meth)

    output = write_to_string(meth)
    output.should contain("case original_name")
    output.should contain("when \"%24select\"")
    output.should contain("\"select\"")
    output.should contain("when \"%24expand\"")
    output.should contain("\"expand\"")
    output.should contain("when \"%24filter\"")
    output.should contain("\"filter\"")
    output.should contain("else original_name")
  end

  it "includes request body parameter in method signature" do
    meth = CodeDOM::CodeMethod.new(name: "post", kind: CodeDOM::CodeMethodKind::RequestGenerator)
    meth.http_method = CodeDOM::HttpMethod::Post
    meth.return_type = CodeDOM::CodeType.new(name: "Pet")

    body_param = CodeDOM::CodeParameter.new(name: "body")
    body_param.kind = CodeDOM::CodeParameterKind::RequestBody
    body_param.type = CodeDOM::CodeType.new(name: "Pet")
    meth.add_parameter(body_param)

    output = write_to_string(meth)
    output.should contain("def post(body : Pet, request_configuration")
  end

  it "generates null check for body parameter" do
    meth = CodeDOM::CodeMethod.new(name: "post", kind: CodeDOM::CodeMethodKind::RequestGenerator)
    meth.http_method = CodeDOM::HttpMethod::Post
    meth.return_type = CodeDOM::CodeType.new(name: "Pet")

    body_param = CodeDOM::CodeParameter.new(name: "body")
    body_param.kind = CodeDOM::CodeParameterKind::RequestBody
    body_param.type = CodeDOM::CodeType.new(name: "Pet")
    meth.add_parameter(body_param)

    output = write_to_string(meth)
    output.should contain("raise ArgumentError.new(\"body cannot be nil\") if body.nil?")
  end

  it "generates Content-Type and Accept headers for body methods" do
    meth = CodeDOM::CodeMethod.new(name: "post", kind: CodeDOM::CodeMethodKind::RequestGenerator)
    meth.http_method = CodeDOM::HttpMethod::Post
    meth.return_type = CodeDOM::CodeType.new(name: "Pet")

    body_param = CodeDOM::CodeParameter.new(name: "body")
    body_param.kind = CodeDOM::CodeParameterKind::RequestBody
    body_param.type = CodeDOM::CodeType.new(name: "Pet")
    meth.add_parameter(body_param)

    output = write_to_string(meth)
    output.should contain("request_info.add_header(\"Content-Type\", \"application/json\")")
    output.should contain("request_info.add_header(\"Accept\", \"application/json\")")
  end

  it "passes body to request info method call" do
    meth = CodeDOM::CodeMethod.new(name: "post", kind: CodeDOM::CodeMethodKind::RequestGenerator)
    meth.http_method = CodeDOM::HttpMethod::Post
    meth.return_type = CodeDOM::CodeType.new(name: "Pet")

    body_param = CodeDOM::CodeParameter.new(name: "body")
    body_param.kind = CodeDOM::CodeParameterKind::RequestBody
    body_param.type = CodeDOM::CodeType.new(name: "Pet")
    meth.add_parameter(body_param)

    output = write_to_string(meth)
    output.should contain("to_post_request_information(body, request_configuration)")
  end

  it "generates Accept header for GET without body" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.http_method = CodeDOM::HttpMethod::Get
    meth.return_type = CodeDOM::CodeType.new(name: "User")

    output = write_to_string(meth)
    output.should contain("request_info.add_header(\"Accept\", \"application/json\")")
    output.should_not contain("Content-Type")
  end

  it "forwards all request configuration values before applying the default Accept header" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.http_method = CodeDOM::HttpMethod::Get
    meth.return_type = CodeDOM::CodeType.new(name: "User")

    output = write_to_string(meth)

    output.should contain("options: request_configuration.try(&.options) || [] of RequestOption")
    output.should contain("request_configuration.try(&.headers).try do |headers|")
    output.should contain("request_info.query_parameters = request_configuration.try(&.query_parameters_hash)")
    output.should contain("unless request_info.contains_header?(\"Accept\")")
    output.index("request_configuration.try(&.headers)").not_nil!.should be < output.index("unless request_info.contains_header?(\"Accept\")").not_nil!
  end

  it "generates Array return type for Complex collection response" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.http_method = CodeDOM::HttpMethod::Get
    rt = CodeDOM::CodeType.new(name: "array")
    rt.collection_kind = CodeDOM::CodeTypeCollectionKind::Complex
    rt.add_generic_type_parameter_value(CodeDOM::CodeType.new(name: "Contact"))
    meth.return_type = rt

    output = write_to_string(meth)
    output.should contain("Channel(Array(Contact))")
    output.should contain("@request_adapter.send_collection(request_info, Contact)")
    output.should_not contain("Array(JSON::Any)")
  end

  it "generates Array return type for Array collection response" do
    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.http_method = CodeDOM::HttpMethod::Get
    rt = CodeDOM::CodeType.new(name: "array")
    rt.collection_kind = CodeDOM::CodeTypeCollectionKind::Array
    rt.add_generic_type_parameter_value(CodeDOM::CodeType.new(name: "Pet"))
    meth.return_type = rt

    output = write_to_string(meth)
    output.should contain("Channel(Array(Pet))")
    output.should contain("@request_adapter.send_collection(request_info, Pet)")
  end

  it "writes model property with Complex collection type as Array(Element)" do
    prop = CodeDOM::CodeProperty.new(name: "contacts")
    ct = CodeDOM::CodeType.new(name: "array")
    ct.collection_kind = CodeDOM::CodeTypeCollectionKind::Complex
    ct.add_generic_type_parameter_value(CodeDOM::CodeType.new(name: "Contact"))
    prop.type = ct

    output = write_to_string(prop)
    output.should contain("property contacts : Array(Contact)")
    output.should_not contain("Array(JSON::Any)")
  end

  it "writes model property with Array collection type as Array(Element)" do
    prop = CodeDOM::CodeProperty.new(name: "names")
    ct = CodeDOM::CodeType.new(name: "array")
    ct.collection_kind = CodeDOM::CodeTypeCollectionKind::Array
    ct.add_generic_type_parameter_value(CodeDOM::CodeType.new(name: "string"))
    prop.type = ct

    output = write_to_string(prop)
    output.should contain("property names : Array(String)")
  end

  it "generates paging loop for inherited odata_next_link" do
    root = CodeDOM::CodeNamespace.init_root_namespace
    ns = root.add_namespace("Models")

    base = CodeDOM::CodeClass.new(name: "BaseCollectionPaginationCountResponse")
    base.kind = CodeDOM::CodeClassKind::Model
    next_link_prop = CodeDOM::CodeProperty.new(name: "odata_next_link")
    next_link_prop.type = CodeDOM::CodeType.new(name: "string")
    base.add_property(next_link_prop)
    ns.add_class(base)

    coll = CodeDOM::CodeClass.new(name: "ContactCollectionResponse")
    coll.kind = CodeDOM::CodeClassKind::Model
    coll.parent_class_name = "BaseCollectionPaginationCountResponse"
    value_prop = CodeDOM::CodeProperty.new(name: "value")
    ct = CodeDOM::CodeType.new(name: "array")
    ct.collection_kind = CodeDOM::CodeTypeCollectionKind::Complex
    ct.add_generic_type_parameter_value(CodeDOM::CodeType.new(name: "Contact"))
    value_prop.type = ct
    coll.add_property(value_prop)
    ns.add_class(coll)

    meth = CodeDOM::CodeMethod.new(name: "get", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.http_method = CodeDOM::HttpMethod::Get
    rt = CodeDOM::CodeType.new(name: "ContactCollectionResponse")
    rt.type_definition = coll
    meth.return_type = rt

    output = write_to_string(meth)
    output.should contain("first_page = channel.receive?")
    output.should contain("while (nlink = first_page.odata_next_link) && !nlink.empty?")
    output.should contain("first_page.value.try { |rv| next_page.value.try { |nv| rv.concat(nv) } }")
  end

  it "uses send_no_content for void return methods" do
    meth = CodeDOM::CodeMethod.new(name: "delete", kind: CodeDOM::CodeMethodKind::RequestExecutor)
    meth.http_method = CodeDOM::HttpMethod::Delete

    output = write_to_string(meth)
    output.should contain("@request_adapter.send_no_content(request_info)")
    output.should_not contain("@request_adapter.send(request_info")
  end

  it "generates with_url method for raw URL builder" do
    meth = CodeDOM::CodeMethod.new(name: "with_url", kind: CodeDOM::CodeMethodKind::RawUrlBuilder)
    param = CodeDOM::CodeParameter.new(name: "raw_url")
    param.kind = CodeDOM::CodeParameterKind::RawUrl
    param.type = CodeDOM::CodeType.new(name: "String")
    meth.add_parameter(param)

    klass = CodeDOM::CodeClass.new(name: "UsersRequestBuilder")
    klass.kind = CodeDOM::CodeClassKind::RequestBuilder
    meth.parent = klass

    output = write_to_string(meth)
    output.should contain("def with_url(raw_url : String) : UsersRequestBuilder")
    output.should contain("raise ArgumentError.new(\"raw_url cannot be nil\") if raw_url.nil?")
    output.should contain("UsersRequestBuilder.new(raw_url, @request_adapter)")
  end
end
