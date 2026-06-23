module OpenApi
  module Http
    module MultipartBody
      include Parsable

      abstract def parts : Array(Parsable)
      abstract def request_adapter : RequestAdapter
      abstract def request_adapter=(value : RequestAdapter)
    end

    class BodyBoundary
      def to_s(io : IO) : Nil
        io << random_boundary
      end

      def to_s : String
        String.build { |str| to_s(str) }
      end

      private def random_boundary : String
        "boundary-#{Random.rand(999999999)}"
      end
    end

    class MultipartBuilder
      @boundary : String
      @parts : Array(String)

      def initialize(@boundary : String)
        @parts = [] of String
      end

      def field(name : String, value : String)
        part = String.build do |str|
          str << "--#{@boundary}\r\n"
          str << %(Content-Disposition: form-data; name="#{name}"\r\n)
          str << "\r\n"
          str << value
        end
        @parts << part
      end

      def file(name : String, filename : String, content_type : String, body : String)
        part = String.build do |str|
          str << "--#{@boundary}\r\n"
          str << %(Content-Disposition: form-data; name="#{name}"; filename="#{filename}"\r\n)
          str << "Content-Type: #{content_type}\r\n"
          str << "\r\n"
          str << body
        end
        @parts << part
      end

      def to_s(io : IO) : Nil
        @parts.each { |part| io << part << "\r\n" }
        io << "--#{@boundary}--"
      end

      def to_s : String
        String.build { |str| to_s(str) }
      end

      def content_type : String
        %(multipart/form-data; boundary="#{@boundary}")
      end
    end
  end
end
