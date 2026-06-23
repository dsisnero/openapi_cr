require "json"
require "random/secure"

module OpenApi
  module Http
    module BackingStore
      abstract def get(key : String) : JSON::Any?
      abstract def set(key : String, value : T) : Nil forall T
      abstract def enumerate_keys : Array(String)
      abstract def subscribe(callback : Proc(String, JSON::Any, JSON::Any, Nil)) : String
      abstract def subscribe_with_id(subscription_id : String, callback : Proc(String, JSON::Any, JSON::Any, Nil)) : Nil
      abstract def unsubscribe(subscription_id : String) : Nil
      abstract def clear
      abstract def changed_values : Hash(String, JSON::Any)
      abstract def enumerate_keys_for_values_changed_to_nil : Array(String)
      abstract def return_only_changed_values? : Bool
      abstract def return_only_changed_values=(value : Bool)
      abstract def initialization_completed? : Bool
      abstract def initialization_completed=(value : Bool)
    end

    module BackedModel
      abstract def backing_store : BackingStore
    end

    alias BackingStoreFactoryProc = Proc(BackingStore)

    module BackingStoreFactory
      class_getter instance : BackingStoreFactoryProc = -> { InMemoryBackingStore.new.as(BackingStore) }
    end

    module BackedModelConverter
      def self.from_json(string : String) : self
        raise "BackedModelConverter.from_json must be implemented by including class"
      end
    end

    class InMemoryBackingStore
      include BackingStore

      @store : Hash(String, JSON::Any)
      @changed : Set(String)
      @subscribers : Hash(String, Proc(String, JSON::Any, JSON::Any, Nil))
      @return_only_changed : Bool
      @initialization_completed : Bool

      def initialize
        @store = {} of String => JSON::Any
        @changed = Set(String).new
        @subscribers = {} of String => Proc(String, JSON::Any, JSON::Any, Nil)
        @return_only_changed = false
        @initialization_completed = true
      end

      def get(key : String) : JSON::Any?
        return if key.strip.empty?

        if @return_only_changed && !@changed.includes?(key)
          return nil
        end

        @store[key]?
      end

      def set(key : String, value : T) : Nil forall T
        return if key.strip.empty?

        current = @store[key]?
        new_val = wrap(value)

        if @changed.includes?(key) || current.nil? || current != new_val
          @changed.add(key) if @initialization_completed

          @store[key] = new_val

          @subscribers.each_value do |callback|
            callback.call(key, current || JSON::Any.new(nil), new_val)
          end
        end
      end

      private def wrap(value : Nil) : JSON::Any
        JSON::Any.new(nil)
      end

      private def wrap(value : Bool) : JSON::Any
        JSON::Any.new(value)
      end

      private def wrap(value : Int32) : JSON::Any
        JSON::Any.new(value.to_i64)
      end

      private def wrap(value : Int64) : JSON::Any
        JSON::Any.new(value)
      end

      private def wrap(value : Float64) : JSON::Any
        JSON::Any.new(value)
      end

      private def wrap(value : String) : JSON::Any
        JSON::Any.new(value)
      end

      private def wrap(value : T) : JSON::Any forall T
        JSON::Any.new(value.to_s)
      end

      def enumerate_keys : Array(String)
        @store.keys.to_a
      end

      def changed_values : Hash(String, JSON::Any)
        @changed.each_with_object({} of String => JSON::Any) do |key, hash|
          if val = @store[key]?
            hash[key] = val
          end
        end
      end

      def enumerate_keys_for_values_changed_to_nil : Array(String)
        @changed.select { |key|
          val = @store[key]?
          val.nil? || val.raw.nil?
        }.to_a
      end

      def return_only_changed_values? : Bool
        @return_only_changed
      end

      def return_only_changed_values=(value : Bool)
        @return_only_changed = value
      end

      def initialization_completed? : Bool
        @initialization_completed
      end

      def initialization_completed=(value : Bool)
        @initialization_completed = value
      end

      def subscribe(callback : Proc(String, JSON::Any, JSON::Any, Nil)) : String
        id = Random::Secure.hex(8)
        @subscribers[id] = callback
        id
      end

      def subscribe_with_id(subscription_id : String, callback : Proc(String, JSON::Any, JSON::Any, Nil)) : Nil
        if subscription_id.strip.empty?
          raise ArgumentError.new("subscription_id cannot be empty")
        end
        @subscribers[subscription_id] = callback
      end

      def unsubscribe(subscription_id : String) : Nil
        @subscribers.delete(subscription_id)
      end

      def clear
        @store.clear
        @changed.clear
      end
    end
  end
end
