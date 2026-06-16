require "json"

module Serde
  macro use_discriminator(field, mapping)
    def self.from_json(string_or_io) : self
      pull = ::JSON::PullParser.new(string_or_io)
      disc = nil
      pull.read_object do |key|
        if key == {{field.stringify}}
          disc = pull.read_string
        else
          pull.skip
        end
      end
      raise "Missing discriminator field '#{{{field.stringify}}}'" unless disc
      case disc
      {% for key, value in mapping %}
      when {{key.stringify}}
        {{value}}.from_json(string_or_io).as(self)
      {% end %}
      else
        raise "Unknown discriminator value '#{disc}' for '#{{{field.stringify}}}'"
      end
    end
  end
end
