require "./src/openapi"
require "./src/openapi_generator"
include OpenApiGenerator::Extensions
e = OpenApiUrlTreeNodeExtensions
failures = 0
t = ->(input : String, expected : String, label : String) {
  result = e.cleanup_parameters_from_path(input)
  if result == expected
    print "."
  else failures+=1; puts "\nFAIL #{label}: #{input.inspect} => #{result.inspect} (expected #{expected.inspect})"
  end
}
t.call("name(idParam='{id}')", "nameWithId", "basic-quoted")
t.call("name(idParam={id})", "nameWithId", "basic-unquoted")
t.call("name(idParamFoo={id})", "nameWithId", "ignore-prefix")
t.call("name(idParam='{id}',idParam2='{id2}')", "nameWithIdWithId2", "two-params")
puts failures==0 ? "\nALL 4 PASS" : "\n#{failures} FAILURES"
