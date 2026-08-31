require "./serialize"
require "./deserialize"
require "json"
require "xml"
require "yaml"

module Serde
  def self.parse_time(value : String) : Time
    Time.parse_rfc3339(value)
  rescue Time::Format::Error
    Time.parse(value, "%F", Time::Location::UTC)
  end

  module Auto
    macro included
      include Serde::Serialize

      private def __serde_from_json_string_array(pull : ::JSON::PullParser, & : Array(String) ->)
        arr = [] of String
        pull.read_array { arr << pull.read_string }
        yield arr
      end

      private def __serde_from_json_any_array(pull : ::JSON::PullParser, & : Array(JSON::Any) ->)
        arr = [] of ::JSON::Any
        pull.read_array { arr << ::JSON.parse(pull.read_raw) }
        yield arr
      end

      private def __serde_from_json_uuid_array(pull : ::JSON::PullParser, & : Array(UUID) ->)
        arr = [] of UUID
        pull.read_array { arr << UUID.new(pull.read_string) }
        yield arr
      end

      protected def after_initialize
      end

      def on_unknown_json_attribute(key : String, pull : ::JSON::PullParser)
        pull.skip
      end

      protected def on_to_json(json : ::JSON::Builder) : Nil
      end

      def serialize(s : Serde::Serializer) : Nil
        {% verbatim do %}
          {% for ivar in @type.instance_vars %}
            {% ann = ivar.annotation(Serde::Field) %}
            {% unless (ann && ann[:ignore]) || {"cause", "callstack", "response_headers", "status_code"}.includes?(ivar.name.stringify) %}
              {% key = (ann && ann[:key]) ? ann[:key] : ivar.name.stringify %}
              {% ivar_type = ivar.type.resolve %}
              {% if ivar_type == String %}
                s.write_string({{key}}, @{{ivar.name}})
              {% elsif ivar_type.nilable? %}
                {% non_nil_type = ivar_type.union_types.reject { |type| type == Nil }.first %}
                if v = @{{ivar.name}}
                  {% if non_nil_type == String %}
                    s.write_string({{key}}, v)
                  {% elsif non_nil_type == Int32 %}
                    s.write_i32({{key}}, v)
                  {% elsif non_nil_type == Int64 %}
                    s.write_i64({{key}}, v)
                  {% elsif non_nil_type == Float64 %}
                    s.write_f64({{key}}, v)
                  {% elsif non_nil_type == Bool %}
                    s.write_bool({{key}}, v)
                  {% elsif non_nil_type <= Serde::Serialize %}
                    s.write_object({{key}}, v)
                  {% else %}
                    s.write_string({{key}}, v.to_s)
                  {% end %}
                else
                  s.write_null({{key}})
                end
              {% elsif ivar_type == Int32 %}
                s.write_i32({{key}}, @{{ivar.name}})
              {% elsif ivar_type == Int64 %}
                s.write_i64({{key}}, @{{ivar.name}})
              {% elsif ivar_type == Float64 %}
                s.write_f64({{key}}, @{{ivar.name}})
              {% elsif ivar_type == Bool %}
                s.write_bool({{key}}, @{{ivar.name}})
              {% elsif ivar_type == Array(String) %}
                s.write_string_array({{key}}, @{{ivar.name}})
              {% elsif ivar_type.resolve < Array && (inner = ivar_type.resolve.type_vars.first) && inner.resolve <= Serde::Serialize %}
                s.write_object_array({{key}}, @{{ivar.name}})
              {% elsif ivar_type <= Serde::Serialize %}
                s.write_object({{key}}, @{{ivar.name}})
              {% else %}
                s.write_string({{key}}, @{{ivar.name}}.to_s)
              {% end %}
            {% end %}
          {% end %}
        {% end %}
      end

      def self.from_json(string_or_io) : self
        new(::JSON::PullParser.new(string_or_io))
      end

      def self.from_xml(string_or_io) : self
        new(::XML::Reader.new(string_or_io))
      end

      def self.from_yaml(string_or_io) : self
        pull = ::YAML::PullParser.new(string_or_io)
        pull.read_stream do
          pull.read_document do
            new(pull)
          end
        end
      end

      def initialize(__serde_pull : ::JSON::PullParser)
        {% verbatim do %}
          {% for ivar in @type.instance_vars %}
            {% ann = ivar.annotation(Serde::Field) %}
            {% ivar_type = ivar.type.resolve %}
            {% unless (ann && ann[:ignore]) || {"cause", "callstack", "response_headers", "status_code"}.includes?(ivar.name.stringify) %}
              {% if ivar_type.nilable? %}
                @{{ivar.name}} = nil
              {% elsif ivar_type == String %}
                @{{ivar.name}} = ""
              {% elsif ivar_type == Int32 %}
                @{{ivar.name}} = 0
              {% elsif ivar_type == Int64 %}
                @{{ivar.name}} = 0_i64
              {% elsif ivar_type == Float64 %}
                @{{ivar.name}} = 0.0
              {% elsif ivar_type == Bool %}
                @{{ivar.name}} = false
              {% elsif ivar_type == Time %}
                @{{ivar.name}} = Time.unix(0)
              {% elsif ivar_type == Array(String) %}
                @{{ivar.name}} = [] of String
              {% elsif ivar_type == Array(JSON::Any) %}
                @{{ivar.name}} = [] of JSON::Any
              {% elsif ivar_type == Bytes %}
                @{{ivar.name}} = Bytes.empty
              {% elsif ivar_type.resolve < Array && (inner = ivar_type.resolve.type_vars.first) && inner.resolve <= Serde::Serialize %}
                @{{ivar.name}} = [] of {{inner}}
              {% elsif ivar_type <= Serde::Serialize %}
                @{{ivar.name}} = {{ivar_type}}.new(::JSON::PullParser.new("{}"))
              {% else %}
                @{{ivar.name}} = {{ivar_type}}.new(0)
              {% end %}
            {% end %}
          {% end %}
          __serde_pull.read_object do |key|
            {% for ivar in @type.instance_vars %}
              {% ann = ivar.annotation(Serde::Field) %}
              {% unless (ann && (ann[:ignore] || ann[:skip_deserialize])) || {"cause", "callstack", "response_headers", "status_code"}.includes?(ivar.name.stringify) %}
                {% match_key = (ann && ann[:key]) ? ann[:key] : ivar.name.stringify %}
                {% ivar_type = ivar.type.resolve %}
                if key == {{match_key}}
                  {% if ivar_type == String %}
                    @{{ivar.name}} = __serde_pull.read_string
                  {% elsif ivar_type == Int32 %}
                    @{{ivar.name}} = __serde_pull.read_int.to_i32
                  {% elsif ivar_type == Int64 %}
                    @{{ivar.name}} = __serde_pull.read_int
                  {% elsif ivar_type == Float64 %}
                    @{{ivar.name}} = __serde_pull.read_float
                  {% elsif ivar_type == Bool %}
                    @{{ivar.name}} = __serde_pull.read_bool
                  {% elsif ivar_type == Time %}
                    @{{ivar.name}} = Serde.parse_time(__serde_pull.read_string)
                  {% elsif ivar_type == UUID %}
                    @{{ivar.name}} = UUID.new(__serde_pull.read_string)
                  {% elsif ivar_type == Array(UUID) %}
                    __serde_from_json_uuid_array(__serde_pull) { |v| @{{ivar.name}} = v }
                  {% elsif ivar_type == Array(Int32) %}
                    @{{ivar.name}} = [] of Int32
                    __serde_pull.read_array { @{{ivar.name}} << __serde_pull.read_int.to_i32 }
                  {% elsif ivar_type == Array(Int64) %}
                    @{{ivar.name}} = [] of Int64
                    __serde_pull.read_array { @{{ivar.name}} << __serde_pull.read_int }
                  {% elsif ivar_type == Array(Float64) %}
                    @{{ivar.name}} = [] of Float64
                    __serde_pull.read_array { @{{ivar.name}} << __serde_pull.read_float }
                  {% elsif ivar_type == Array(Bool) %}
                    @{{ivar.name}} = [] of Bool
                    __serde_pull.read_array { @{{ivar.name}} << __serde_pull.read_bool }
                  {% elsif ivar_type.resolve < Array && (inner = ivar_type.resolve.type_vars.first) && inner.resolve < Enum %}
                    @{{ivar.name}} = [] of {{inner}}
                    __serde_pull.read_array { @{{ivar.name}} << {{inner}}.parse(__serde_pull.read_string) }
                  {% elsif ivar_type == Array(String) %}
                    __serde_from_json_string_array(__serde_pull) { |v| @{{ivar.name}} = v }
                  {% elsif ivar_type == Array(JSON::Any) %}
                    __serde_from_json_any_array(__serde_pull) { |v| @{{ivar.name}} = v }
                  {% elsif ivar_type == Bytes %}
                    @{{ivar.name}} = __serde_pull.read_string.to_slice
                  {% elsif ivar_type.resolve < Array && (inner = ivar_type.resolve.type_vars.first) && inner.resolve <= Serde::Serialize %}
                    __serde_pull.read_array do
                      @{{ivar.name}} << {{inner}}.new(__serde_pull)
                    end
                  {% elsif ivar_type <= Serde::Serialize %}
                    @{{ivar.name}} = {{ivar_type}}.new(__serde_pull)
                  {% elsif ivar_type.nilable? %}
                    if __serde_pull.read_null?
                      @{{ivar.name}} = nil
                    else
                      {% non_nil_type = ivar_type.union_types.reject { |type| type == Nil }.first %}
                      {% if non_nil_type == String %}
                        @{{ivar.name}} = __serde_pull.read_string
                      {% elsif non_nil_type == Int32 %}
                        @{{ivar.name}} = __serde_pull.read_int.to_i32
                      {% elsif non_nil_type == Int64 %}
                        @{{ivar.name}} = __serde_pull.read_int
                      {% elsif non_nil_type == Float64 %}
                        @{{ivar.name}} = __serde_pull.read_float
                      {% elsif non_nil_type == Bool %}
                        @{{ivar.name}} = __serde_pull.read_bool
                      {% elsif non_nil_type == Time %}
                        @{{ivar.name}} = Serde.parse_time(__serde_pull.read_string)
                      {% elsif non_nil_type == UUID %}
                        @{{ivar.name}} = UUID.new(__serde_pull.read_string)
                      {% elsif non_nil_type == Array(UUID) %}
                        __serde_from_json_uuid_array(__serde_pull) { |v| @{{ivar.name}} = v }
                      {% elsif non_nil_type == Array(Int32) %}
                        @{{ivar.name}} = [] of Int32
                        __serde_pull.read_array { @{{ivar.name}}.not_nil! << __serde_pull.read_int.to_i32 }
                      {% elsif non_nil_type == Array(Int64) %}
                        @{{ivar.name}} = [] of Int64
                        __serde_pull.read_array { @{{ivar.name}}.not_nil! << __serde_pull.read_int }
                      {% elsif non_nil_type == Array(Float64) %}
                        @{{ivar.name}} = [] of Float64
                        __serde_pull.read_array { @{{ivar.name}}.not_nil! << __serde_pull.read_float }
                      {% elsif non_nil_type == Array(Bool) %}
                        @{{ivar.name}} = [] of Bool
                        __serde_pull.read_array { @{{ivar.name}}.not_nil! << __serde_pull.read_bool }
                      {% elsif non_nil_type.resolve < Array && (inner = non_nil_type.resolve.type_vars.first) && inner.resolve < Enum %}
                        @{{ivar.name}} = [] of {{inner}}
                        __serde_pull.read_array { @{{ivar.name}}.not_nil! << {{inner}}.parse(__serde_pull.read_string) }
                      {% elsif non_nil_type == Array(String) %}
                        __serde_from_json_string_array(__serde_pull) { |v| @{{ivar.name}} = v }
                      {% elsif non_nil_type == Array(JSON::Any) %}
                        __serde_from_json_any_array(__serde_pull) { |v| @{{ivar.name}} = v }
                      {% elsif non_nil_type == Bytes %}
                        @{{ivar.name}} = __serde_pull.read_string.to_slice
                      {% elsif non_nil_type.resolve < Array && (inner = non_nil_type.resolve.type_vars.first) && inner.resolve <= Serde::Serialize %}
                        @{{ivar.name}} = [] of {{inner}}
                        __serde_pull.read_array do
                          @{{ivar.name}}.not_nil! << {{inner}}.new(__serde_pull)
                        end
                      {% elsif non_nil_type <= Serde::Serialize %}
                        @{{ivar.name}} = {{non_nil_type}}.new(__serde_pull)
                      {% elsif non_nil_type == JSON::Any %}
                        @{{ivar.name}} = ::JSON.parse(__serde_pull.read_string)
                      {% elsif non_nil_type == Array(JSON::Any) %}
                        __serde_from_json_any_array(__serde_pull) { |v| @{{ivar.name}} = v }
                      {% else %}
                        @{{ivar.name}} = {{non_nil_type}}.parse(__serde_pull.read_string)
                      {% end %}
                    end
                  {% elsif ivar_type == JSON::Any %}
                    @{{ivar.name}} = ::JSON.parse(__serde_pull.read_string)
                  {% elsif ivar_type == Array(JSON::Any) %}
                    __serde_from_json_any_array(__serde_pull) { |v| @{{ivar.name}} = v }
                  {% else %}
                    @{{ivar.name}} = {{ivar_type}}.parse(__serde_pull.read_string)
                  {% end %}
                  next
                end
              {% end %}
            {% end %}
            on_unknown_json_attribute(key, __serde_pull)
          end
          after_initialize
        {% end %}
      end

      def initialize(__serde_reader : ::XML::Reader)
        {% verbatim do %}
          {% for ivar in @type.instance_vars %}
            {% ann = ivar.annotation(Serde::Field) %}
            {% ivar_type = ivar.type.resolve %}
            {% unless (ann && ann[:ignore]) || {"cause", "callstack", "response_headers", "status_code"}.includes?(ivar.name.stringify) %}
              {% if ivar_type.nilable? %}
                @{{ivar.name}} = nil
              {% elsif ivar_type == String %}
                @{{ivar.name}} = ""
              {% elsif ivar_type == Int32 %}
                @{{ivar.name}} = 0
              {% elsif ivar_type == Int64 %}
                @{{ivar.name}} = 0_i64
              {% elsif ivar_type == Float64 %}
                @{{ivar.name}} = 0.0
              {% elsif ivar_type == Bool %}
                @{{ivar.name}} = false
              {% elsif ivar_type == Array(String) %}
                @{{ivar.name}} = [] of String
              {% elsif ivar_type <= Serde::Serialize %}
                @{{ivar.name}} = {{ivar_type}}.new(::JSON::PullParser.new("{}"))
              {% else %}
                @{{ivar.name}} = {{ivar_type}}.new(0)
              {% end %}
            {% end %}
          {% end %}
          base_depth = __serde_reader.depth
          while __serde_reader.read
            case __serde_reader.node_type
            when ::XML::Reader::Type::ELEMENT
              if __serde_reader.depth == base_depth + 1
          {% for ivar in @type.instance_vars %}
            {% ann = ivar.annotation(Serde::Field) %}
                  {% unless (ann && ann[:ignore]) || {"cause", "callstack", "response_headers", "status_code"}.includes?(ivar.name.stringify) %}
                    {% match_key = (ann && ann[:key]) ? ann[:key] : ivar.name.stringify %}
                    {% ivar_type = ivar.type.resolve %}
                    if __serde_reader.name == {{match_key}}
                      {% if ivar_type == String %}
                        @{{ivar.name}} = Serde.read_xml_text(__serde_reader)
                      {% elsif ivar_type == Int32 %}
                        @{{ivar.name}} = Serde.read_xml_text(__serde_reader).to_i32
                      {% elsif ivar_type == Int64 %}
                        @{{ivar.name}} = Serde.read_xml_text(__serde_reader).to_i64
                      {% elsif ivar_type == Float64 %}
                        @{{ivar.name}} = Serde.read_xml_text(__serde_reader).to_f64
                      {% elsif ivar_type == Bool %}
                        @{{ivar.name}} = Serde.read_xml_text(__serde_reader) == "true"
                      {% elsif ivar_type.nilable? %}
                        {% non_nil_type = ivar_type.union_types.reject { |type| type == Nil }.first %}
                        {% if non_nil_type == String %}
                          @{{ivar.name}} = Serde.read_xml_text(__serde_reader)
                        {% elsif non_nil_type == Int32 %}
                          @{{ivar.name}} = Serde.read_xml_text(__serde_reader).to_i32
                        {% elsif non_nil_type == Int64 %}
                          @{{ivar.name}} = Serde.read_xml_text(__serde_reader).to_i64
                        {% elsif non_nil_type == Float64 %}
                          @{{ivar.name}} = Serde.read_xml_text(__serde_reader).to_f64
                        {% elsif non_nil_type == Bool %}
                          @{{ivar.name}} = Serde.read_xml_text(__serde_reader) == "true"
                        {% elsif non_nil_type <= Serde::Serialize %}
                          @{{ivar.name}} = {{non_nil_type}}.new(__serde_reader)
                        {% else %}
                          @{{ivar.name}} = {{non_nil_type}}.parse(Serde.read_xml_text(__serde_reader))
                        {% end %}
                      {% elsif ivar_type <= Serde::Serialize %}
                        @{{ivar.name}} = {{ivar_type}}.new(__serde_reader)
                      {% else %}
                        @{{ivar.name}} = {{ivar_type}}.parse(Serde.read_xml_text(__serde_reader))
                      {% end %}
                    end
                  {% end %}
                {% end %}
              end
            when ::XML::Reader::Type::END_ELEMENT
              break if __serde_reader.depth <= base_depth
            end
          end
          after_initialize
        {% end %}
      end

      def initialize(__serde_yaml : ::YAML::PullParser)
        {% verbatim do %}
          {% for ivar in @type.instance_vars %}
            {% ann = ivar.annotation(Serde::Field) %}
            {% ivar_type = ivar.type.resolve %}
            {% unless (ann && ann[:ignore]) || {"cause", "callstack", "response_headers", "status_code"}.includes?(ivar.name.stringify) %}
              {% if ivar_type.nilable? %}
                @{{ivar.name}} = nil
              {% elsif ivar_type == String %}
                @{{ivar.name}} = ""
              {% elsif ivar_type == Int32 %}
                @{{ivar.name}} = 0
              {% elsif ivar_type == Int64 %}
                @{{ivar.name}} = 0_i64
              {% elsif ivar_type == Float64 %}
                @{{ivar.name}} = 0.0
              {% elsif ivar_type == Bool %}
                @{{ivar.name}} = false
              {% elsif ivar_type == Array(String) %}
                @{{ivar.name}} = [] of String
              {% elsif ivar_type <= Serde::Serialize %}
                @{{ivar.name}} = {{ivar_type}}.new(::JSON::PullParser.new("{}"))
              {% else %}
                @{{ivar.name}} = {{ivar_type}}.new(0)
              {% end %}
            {% end %}
          {% end %}
          __serde_yaml.read_mapping do
            loop do
              break if __serde_yaml.kind.mapping_end?
              key = __serde_yaml.read_scalar
              matched = false
              {% for ivar in @type.instance_vars %}
                {% ann = ivar.annotation(Serde::Field) %}
                {% unless (ann && ann[:ignore]) || {"cause", "callstack", "response_headers", "status_code"}.includes?(ivar.name.stringify) %}
                  {% match_key = (ann && ann[:key]) ? ann[:key] : ivar.name.stringify %}
                  {% ivar_type = ivar.type.resolve %}
                  if key == {{match_key}}
                    {% if ivar_type == String %}
                      if __serde_yaml.kind.scalar?
                        @{{ivar.name}} = __serde_yaml.read_scalar
                        matched = true
                      end
                    {% elsif ivar_type == Int32 %}
                      if __serde_yaml.kind.scalar?
                        @{{ivar.name}} = __serde_yaml.read_scalar.to_i32
                        matched = true
                      end
                    {% elsif ivar_type == Int64 %}
                      if __serde_yaml.kind.scalar?
                        @{{ivar.name}} = __serde_yaml.read_scalar.to_i64
                        matched = true
                      end
                    {% elsif ivar_type == Float64 %}
                      if __serde_yaml.kind.scalar?
                        @{{ivar.name}} = __serde_yaml.read_scalar.to_f64
                        matched = true
                      end
                    {% elsif ivar_type == Bool %}
                      if __serde_yaml.kind.scalar?
                        @{{ivar.name}} = __serde_yaml.read_scalar == "true"
                        matched = true
                      end
                    {% elsif ivar_type.nilable? %}
                      {% non_nil_type = ivar_type.union_types.reject { |type| type == Nil }.first %}
                      {% if non_nil_type == String %}
                        if __serde_yaml.kind.scalar?
                          @{{ivar.name}} = __serde_yaml.read_scalar
                          matched = true
                        end
                      {% elsif non_nil_type == Int32 %}
                        if __serde_yaml.kind.scalar?
                          @{{ivar.name}} = __serde_yaml.read_scalar.to_i32
                          matched = true
                        end
                      {% elsif non_nil_type == Int64 %}
                        if __serde_yaml.kind.scalar?
                          @{{ivar.name}} = __serde_yaml.read_scalar.to_i64
                          matched = true
                        end
                      {% elsif non_nil_type == Float64 %}
                        if __serde_yaml.kind.scalar?
                          @{{ivar.name}} = __serde_yaml.read_scalar.to_f64
                          matched = true
                        end
                      {% elsif non_nil_type == Bool %}
                        if __serde_yaml.kind.scalar?
                          @{{ivar.name}} = __serde_yaml.read_scalar == "true"
                          matched = true
                        end
                      {% elsif non_nil_type <= Serde::Serialize %}
                        if __serde_yaml.kind.mapping_start?
                          @{{ivar.name}} = {{non_nil_type}}.new(__serde_yaml)
                          matched = true
                        end
                      {% end %}
                    {% elsif ivar_type <= Serde::Serialize %}
                      if __serde_yaml.kind.mapping_start?
                        @{{ivar.name}} = {{ivar_type}}.new(__serde_yaml)
                        matched = true
                      end
                    {% elsif ivar_type == Array(String) %}
                      if __serde_yaml.kind.sequence_start?
                        @{{ivar.name}} = [] of String
                        __serde_yaml.read_sequence do
                          loop do
                            break unless __serde_yaml.kind.scalar?
                            @{{ivar.name}} << __serde_yaml.read_scalar
                          end
                        end
                        matched = true
                      end
                    {% else %}
                      if __serde_yaml.kind.scalar?
                        @{{ivar.name}} = {{ivar_type}}.parse(__serde_yaml.read_scalar)
                        matched = true
                      end
                    {% end %}
                  end
                {% end %}
              {% end %}
              __serde_yaml.skip unless matched
          after_initialize
            end
          end
        {% end %}
      end

      def self.deserialize(d : Serde::Deserializer) : self
        {% verbatim do %}
          obj = from_json("{}")
          {% for ivar in @type.instance_vars %}
            {% ann = ivar.annotation(Serde::Field) %}
            {% unless (ann && ann[:ignore]) || {"cause", "callstack", "response_headers", "status_code"}.includes?(ivar.name.stringify) %}
              {% key = (ann && ann[:key]) ? ann[:key] : ivar.name.stringify %}
              {% ivar_type = ivar.type.resolve %}
              {% if ivar_type == String %}
                if d.has_field({{key}})
                  obj.{{ivar.name}} = d.read_field({{key}}).read_string
                end
              {% elsif ivar_type == Int32 %}
                if d.has_field({{key}})
                  obj.{{ivar.name}} = d.read_field({{key}}).read_i32
                end
              {% elsif ivar_type == Int64 %}
                if d.has_field({{key}})
                  obj.{{ivar.name}} = d.read_field({{key}}).read_i64
                end
              {% elsif ivar_type == Float64 %}
                if d.has_field({{key}})
                  obj.{{ivar.name}} = d.read_field({{key}}).read_f64
                end
              {% elsif ivar_type == Bool %}
                if d.has_field({{key}})
                  obj.{{ivar.name}} = d.read_field({{key}}).read_bool
                end
              {% elsif ivar_type == Time %}
                if d.has_field({{key}})
                  obj.{{ivar.name}} = Serde.parse_time(d.read_field({{key}}).read_string)
                end
              {% elsif ivar_type == Array(String) %}
                if d.has_field({{key}})
                  obj.{{ivar.name}} = d.read_field({{key}}).read_string_array
                end
              {% elsif ivar_type.nilable? %}
                {% non_nil_type = ivar_type.union_types.reject { |type| type == Nil }.first %}
                {% if non_nil_type == String %}
                  obj.{{ivar.name}} = d.has_field({{key}}) ? d.read_field({{key}}).read_string : nil
                {% elsif non_nil_type == Int32 %}
                  obj.{{ivar.name}} = d.has_field({{key}}) ? d.read_field({{key}}).read_i32 : nil
                {% elsif non_nil_type == Int64 %}
                  obj.{{ivar.name}} = d.has_field({{key}}) ? d.read_field({{key}}).read_i64 : nil
                {% elsif non_nil_type == Float64 %}
                  obj.{{ivar.name}} = d.has_field({{key}}) ? d.read_field({{key}}).read_f64 : nil
                {% elsif non_nil_type == Bool %}
                  obj.{{ivar.name}} = d.has_field({{key}}) ? d.read_field({{key}}).read_bool : nil
                {% elsif non_nil_type == Time %}
                  obj.{{ivar.name}} = d.has_field({{key}}) ? Serde.parse_time(d.read_field({{key}}).read_string) : nil
                {% elsif non_nil_type == Array(String) %}
                  obj.{{ivar.name}} = d.has_field({{key}}) ? d.read_field({{key}}).read_string_array : nil
                {% elsif non_nil_type == Array(JSON::Any) || non_nil_type == JSON::Any || non_nil_type == Bytes || non_nil_type <= Serde::Serialize %}
                  # skip: unsupported in deserialize path
                {% elsif non_nil_type.resolve < Array && (inner = non_nil_type.resolve.type_vars.first) && inner.resolve <= Serde::Serialize %}
                  # skip: array-of-object unsupported in deserialize path
                {% else %}
                  obj.{{ivar.name}} = d.has_field({{key}}) ? {{non_nil_type}}.parse(d.read_field({{key}}).read_string) : nil
                {% end %}
              {% else %}
                {% if ivar_type == Array(JSON::Any) || ivar_type == JSON::Any || ivar_type == Bytes || ivar_type <= Serde::Serialize %}
                  # skip: unsupported in deserialize path
                {% elsif ivar_type.resolve < Array && (inner = ivar_type.resolve.type_vars.first) && inner.resolve <= Serde::Serialize %}
                  # skip: array-of-object unsupported in deserialize path
                {% else %}
                  if d.has_field({{key}})
                    obj.{{ivar.name}} = {{ivar_type}}.parse(d.read_field({{key}}).read_string)
                  end
                {% end %}
              {% end %}
            {% end %}
          {% end %}
          obj
        {% end %}
      end

      def to_json(json : ::JSON::Builder) : Nil
        {% verbatim do %}
          json.object do
            {% for ivar in @type.instance_vars %}
              {% ann = ivar.annotation(Serde::Field) %}
              {% unless (ann && ann[:ignore]) || {"cause", "callstack", "response_headers", "status_code"}.includes?(ivar.name.stringify) %}
                {% key = (ann && ann[:key]) ? ann[:key] : ivar.name.stringify %}
                %v = @{{ivar.name}}
                unless %v.nil?
                  if %v.responds_to?(:empty?)
                    json.field({{key}}, %v) unless %v.empty?
                  else
                    json.field({{key}}, %v)
                  end
                end
              {% end %}
            {% end %}
            on_to_json(json)
          end
        {% end %}
      end

      def to_yaml(yaml : ::YAML::Nodes::Builder) : Nil
        {% verbatim do %}
          yaml.mapping do
            {% for ivar in @type.instance_vars %}
              {% ann = ivar.annotation(Serde::Field) %}
              {% unless (ann && ann[:ignore]) || {"cause", "callstack", "response_headers", "status_code"}.includes?(ivar.name.stringify) %}
                {% key = (ann && ann[:key]) ? ann[:key] : ivar.name.stringify %}
                {{key}}.to_yaml(yaml)
                @{{ivar.name}}.to_yaml(yaml)
              {% end %}
            {% end %}
          end
        {% end %}
      end
    end
  end

  def self.read_xml_text(reader : ::XML::Reader) : String
    while reader.read
      return reader.value if reader.node_type == ::XML::Reader::Type::TEXT
    end
    ""
  end
end

macro use_discriminator(field, mapping)
    def self.from_json(string_or_io) : self
      pull = ::JSON::PullParser.new(string_or_io)
      disc = nil
      pull.read_object do |key|
        if key == {{field}}
          disc = pull.read_string
        else
          pull.skip
        end
      end
      raise "Missing discriminator: {{field.id}}" unless disc
      case disc
      {% for key, value in mapping %}
      when {{key.stringify}}
        {{value}}.from_json(string_or_io).as(self)
      {% end %}
      else
        raise "Unknown discriminator: #{disc}"
      end
    end
  end
