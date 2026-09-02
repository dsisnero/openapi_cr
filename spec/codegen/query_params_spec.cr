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
              {"name": "direction", "in": "query", "schema": {"type": "string", "enum": ["asc", "desc"]}}
            ],
            "responses": {"200": {"description": "OK"}}
          }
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
        qp_content.should contain("property before : Time")
        qp_content.should contain("require \"./get_direction_query_parameter_type\"")

        builder_file = paths.find { |p| p.ends_with?("users/users_request_builder.cr") }
        builder_file.should_not be_nil
        File.read(builder_file.not_nil!).should contain("require \"./users_request_builder_get_query_parameters\"")

        enum_file = paths.find { |p| p.ends_with?("users/get_direction_query_parameter_type.cr") }
        enum_file.should_not be_nil
        File.read(enum_file.not_nil!).should contain("module Users")
      end
    end
  end
end
