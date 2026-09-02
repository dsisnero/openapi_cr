require "../spec_helper"

include OpenApiGenerator

describe "operation query parameter construction" do
  it "preserves wire names, disambiguates symbols, and declares inline enums" do
    json = %({
      "openapi": "3.0.1", "info": {"title": "Test", "version": "1.0"},
      "paths": {"/reports": {
        "parameters": [
          {"name": "$select", "in": "query", "schema": {"type": "string"}}
        ],
        "get": {"summary": "Lists reports", "parameters": [
          {"name": "select", "in": "query", "schema": {"type": "integer", "format": "int64"}},
          {"name": "page", "in": "query", "schema": {"type": "string"}},
          {"name": "page", "in": "query", "schema": {"type": "string"}},
          {"name": "status", "in": "query", "deprecated": true,
           "schema": {"type": "string", "enum": ["open", "closed"]}},
          {"name": "tags", "in": "query",
           "schema": {"type": "array", "items": {"type": "string", "enum": ["a", "b"]}}}
        ], "responses": {"204": {"description": "No content"}}}
      }}
    })

    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("Client", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    reports_namespace = root.find_namespace_by_name("Client.reports")
    reports_namespace.should_not be_nil
    reports = reports_namespace.as(CodeDOM::CodeNamespace)
      .find_child_by_name("ReportsRequestBuilder", find_in_child_elements: false)
      .as(CodeDOM::CodeClass)
    query_parameters = reports.inner_classes.find! { |klass| klass.kind == CodeDOM::CodeClassKind::QueryParameters }

    query_parameters.documentation.description_template.should eq("Lists reports")
    query_parameters.properties.map(&.name).should eq(["page", "select", "select0", "status", "tags"])
    query_parameters.properties.find!(&.name.==("select")).serialization_name.should eq("$select")
    query_parameters.properties.find!(&.name.==("select0")).serialization_name.should eq("select")

    status = query_parameters.properties.find!(&.name.==("status"))
    (status.deprecation || raise "status query parameter was not marked deprecated").description.should contain("deprecated")
    status_enum = status.type.as(CodeDOM::CodeType).type_definition.as(CodeDOM::CodeEnum)
    status_enum.options.map(&.serialization_name).should eq(["open", "closed"])

    tags = query_parameters.properties.find!(&.name.==("tags"))
    tags.type.not_nil!.collection_kind.should eq(CodeDOM::CodeTypeCollectionKind::Array)
    tags.type.as(CodeDOM::CodeType).type_definition.should be_a(CodeDOM::CodeEnum)

    tmpdir = File.join(Dir.tempdir, "query_parameter_contract_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)
    begin
      paths = Codegen::CodeRenderer.new(tmpdir, "Client").render_namespace(root)
      query_file = paths.find!(&.includes?("query_parameters"))
      File.read(query_file).should contain("property tags : Array(GetTagsQueryParameterType)")
    ensure
      FileUtils.rm_rf(tmpdir)
    end
  end

  it "resolves reusable query parameters before generating the request configuration" do
    doc = OpenAPI::OpenApiDocument.from_json(%({
      "openapi": "3.0.1", "info": {"title": "Test", "version": "1.0"},
      "components": {"parameters": {
        "page": {"name": "page", "in": "query", "schema": {"type": "integer"}},
        "per-page": {"name": "per_page", "in": "query", "schema": {"type": "integer"}}
      }},
      "paths": {"/repos": {"get": {
        "parameters": [
          {"$ref": "#/components/parameters/page"},
          {"$ref": "#/components/parameters/per-page"}
        ],
        "responses": {"204": {"description": "No content"}}
      }}}
    }))

    builder = KiotaBuilder.new("Client", "Models")
    root = builder.create_source_model(builder.create_uri_space(doc))
    repos_namespace = root.find_namespace_by_name("Client.repos").as(CodeDOM::CodeNamespace)
    repos = repos_namespace.find_child_by_name("ReposRequestBuilder", find_in_child_elements: false).as(CodeDOM::CodeClass)
    query_parameters = repos.inner_classes.find! { |klass| klass.kind == CodeDOM::CodeClassKind::QueryParameters }

    query_parameters.properties.map(&.name).should eq(["page", "per_page"])
    query_parameters.properties.map(&.serialization_name).should eq(["", ""])
  end
end
