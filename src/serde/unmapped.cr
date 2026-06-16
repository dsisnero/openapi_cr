require "json"

module Serde
  module Unmapped
    @[Serde::Field(ignore: true)]
    property json_unmapped = Hash(String, JSON::Any).new

    macro included
      def on_unknown_json_attribute(key : String, pull : ::JSON::PullParser)
        json_unmapped[key] = ::JSON::Any.new(pull)
      end

      def on_to_json(json : ::JSON::Builder) : Nil
        json_unmapped.each do |key, value|
          json.field(key) { value.to_json(json) }
        end
      end
    end
  end
end
