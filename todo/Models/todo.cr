require "../../../http/abstractions"
require "../../../http/auth_provider"

include OpenapiCr::Http

class Todo
  include JSON::Serializable

  property Notes : String?
  property id : String?
  property subject : String?
end
