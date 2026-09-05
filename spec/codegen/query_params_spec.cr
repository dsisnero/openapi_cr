require "../spec_helper"

include OpenApiGenerator

describe "Query parameter class generation" do
  it "renders query parameter class as separate file" do
    json = %({
      "openapi": "3.0.1",
      "info": {"title": "Test", "version": "1.0.0"},
      "paths": {
        "/users": {
          "get": {
            "operationId": "listUsers",
            "parameters": [
              {"name": "$top", "in": "query", "schema": {"type": "integer"}},
              {"name": "$skip", "in": "query", "schema": {"type": "integer"}},
              {"name": "$filter", "in": "query", "schema": {"type": "string"}},
              {"name": "before", "in": "query", "schema": {"type": "string", "format": "date-time"}},
              {"name": "direction", "in": "query", "schema": {"type": "string", "enum": ["asc", "desc"]}},
              {"name": "tags", "in": "query", "schema": {"type": "array", "items": {"type": "string", "enum": ["a", "b"]}}},
              {"name": "severity", "in": "query", "schema": {"$ref": "#/components/schemas/AlertSeverity"}}
            ],
            "responses": {"200": {"description": "OK"}}
          },
          "post": {
            "operationId": "createUser",
            "parameters": [
              {"name": "dry_run", "in": "query", "schema": {"type": "boolean"}}
            ],
            "responses": {"200": {"description": "OK"}}
          }
        }
      },
      "components": {
        "schemas": {
          "AlertSeverity": {"type": "string", "enum": ["high", "low"]}
        }
      }
    })

    doc = OpenAPI::OpenApiDocument.from_json(json)
    builder = KiotaBuilder.new("Client", "Models")
    tree = builder.create_uri_space(doc)
    builder.create_source_model(tree)
    Refiners::CrystalRefiner.refine(builder.root_namespace.not_nil!)

    tmpdir = File.join(Dir.tempdir, "qp_test_#{Random.rand(99999)}")
    Dir.mkdir_p(tmpdir)

    begin
      renderer = Codegen::CodeRenderer.new(tmpdir)
      if rn = builder.root_namespace
        paths = renderer.render_namespace(rn)
        qp_file = paths.find { |p| p.includes?("query_parameters") }
        qp_file.should_not be_nil
        qp_content = File.read(qp_file.not_nil!)
        qp_content.should contain("module Users")
        qp_content.should contain("include OpenApi::Http::RequestQueryParameters")
        qp_content.should contain("property before : Time?")
        qp_content.should contain("property severity : Models::AlertSeverity?")
        qp_content.should contain("property tags : Array(GetTagsQueryParameterType)?")
        qp_content.should contain("h[\"tags\"] = v.join(\",\")")
        qp_content.should contain("def initialize")
        qp_content.should contain("require \"./get_direction_query_parameter_type\"")
        qp_content.should contain("require \"./../../models/alert_severity\"")

        builder_file = paths.find { |p| p.ends_with?("users/users_request_builder.cr") }
        builder_file.should_not be_nil
        builder_content = File.read(builder_file.not_nil!)
        builder_content.should contain("require \"./users_request_builder_get_query_parameters\"")
        builder_content.should contain("require \"./query_parameters\"")

        factory_file = paths.find { |p| p.ends_with?("users/query_parameters.cr") }
        factory_file.should_not be_nil
        factory_content = File.read(factory_file.not_nil!)
        factory_content.should contain("module Users")
        factory_content.should contain("def self.get_query_parameters : UsersRequestBuilderGetQueryParameters")
        factory_content.should contain("UsersRequestBuilderGetQueryParameters.new")
        factory_content.should contain("def self.post_query_parameters : UsersRequestBuilderPostQueryParameters")
        factory_content.should contain("UsersRequestBuilderPostQueryParameters.new")
        factory_content.should contain("require \"./users_request_builder_get_query_parameters\"")
        factory_content.should contain("require \"./users_request_builder_post_query_parameters\"")

        enum_file = paths.find { |p| p.ends_with?("users/get_direction_query_parameter_type.cr") }
        enum_file.should_not be_nil
        File.read(enum_file.not_nil!).should contain("module Users")

        model_enum_file = paths.find { |p| p.ends_with?("models/alert_severity.cr") }
        model_enum_file.should_not be_nil
      end
    end
  end
end
