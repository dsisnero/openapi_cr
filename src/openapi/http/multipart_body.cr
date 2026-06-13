module Openapi
  module Http
    module MultipartBody
      include Parsable
      abstract def parts : Array(Parsable)
      abstract def request_adapter : RequestAdapter
      abstract def request_adapter=(value : RequestAdapter)
    end
  end
end
