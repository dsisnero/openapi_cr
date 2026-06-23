require "../../../http/abstractions"
require "../../../http/auth_provider"

include OpenapiCr::Http

class NewTodo
  include JSON::Serializable

  property Notes : String?
  property subject : String?
end
