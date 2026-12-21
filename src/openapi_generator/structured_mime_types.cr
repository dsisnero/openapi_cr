module OpenApiGenerator
  # Port of Kiota's StructuredMimeTypesCollection: media types are kept with
  # their q-priority, matched case-insensitively, and enumerated by priority.
  class StructuredMimeTypes
    record Entry, key : String, priority : Float64, index : Int32

    getter entries : Array(Entry)

    def initialize(formats : Enumerable(String))
      parsed = [] of Entry
      formats.each_with_index do |raw, index|
        if entry = self.class.parse_entry(raw, index)
          parsed << entry
        end
      end
      @entries = parsed.each_with_index.to_a.sort { |left, right|
        priority_order = right[0].priority <=> left[0].priority
        priority_order == 0 ? left[1] <=> right[1] : priority_order
      }.map(&.[0])
    end

    def self.parse_entry(raw : String, index : Int32 = 0) : Entry?
      return nil if raw.empty?
      parts = raw.split(';')
      media_type = parts[0].strip.downcase
      return nil if media_type.empty?
      priority = 1.0
      parameters = [] of String
      parts[1..].each do |part|
        stripped = part.strip
        next if stripped.empty?
        name, value = stripped.split('=', 2)
        name = name.strip
        value = value.to_s.strip
        if name.downcase == "q"
          priority = value.to_f? || priority
        elsif !name.empty?
          parameters << "#{name.downcase}=#{value.downcase}"
        end
      end
      key = parameters.empty? ? media_type : "#{media_type};#{parameters.join(';')}"
      Entry.new(key, priority, index)
    end

    # Resolve the priority configured for a media type, including vendor
    # subtype stripping and fallback to the type without parameters.
    def priority_for(media_type : String) : Float64?
      if entry = find_entry(media_type)
        return entry.priority
      end
      if media_type.includes?('+')
        stripped = media_type.gsub(/[^\/+]+\+/i, "")
        if entry = find_entry(stripped)
          return entry.priority
        end
      end
      if media_type.includes?(';')
        base = media_type.split(';', 2).first
        if entry = find_entry(base)
          return entry.priority
        end
        if base.includes?('+')
          stripped = base.gsub(/[^\/+]+\+/i, "")
          if entry = find_entry(stripped)
            return entry.priority
          end
        end
      end
      nil
    end

    def size : Int32
      @entries.size
    end

    def empty? : Bool
      @entries.empty?
    end

    def contains?(media_type : String?) : Bool
      return false if media_type.nil? || media_type.empty?
      !find_entry(media_type).nil?
    end

    def first_key : String?
      entry = @entries.first?
      return nil unless entry
      normalized_name(entry)
    end

    def normalized_media_type(raw : String) : String
      entry = self.class.parse_entry(raw)
      normalized_name(entry) if entry
    end

    private def find_entry(media_type : String) : Entry?
      entry = self.class.parse_entry(media_type)
      return nil unless entry
      @entries.find { |candidate| candidate.key == entry.key }
    end

    private def normalized_name(entry : Entry) : String
      if entry.priority >= 1.0
        entry.key
      else
        "#{entry.key};q=#{entry.priority}"
      end
    end
  end
end
