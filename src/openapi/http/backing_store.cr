module Openapi
  module Http
    module BackingStore
      abstract def get(key : String) : JSON::Any?
      abstract def set(key : String, value : T) : Nil forall T
      abstract def enumerate_keys : Array(String)
      abstract def subscribe(callback : Proc(String, JSON::Any, JSON::Any, Nil)) : String
      abstract def unsubscribe(subscription_id : String)
      abstract def clear
      abstract def changed_values : Hash(String, JSON::Any)
      abstract def return_only_changed_values? : Bool
      abstract def return_only_changed_values=(value : Bool)
      abstract def initialization_completed? : Bool
      abstract def initialization_completed=(value : Bool)
    end

    class InMemoryBackingStore
      include BackingStore

      @store : Hash(String, JSON::Any)
      @changed : Set(String)
      @return_only_changed : Bool
      @initialization_completed : Bool

      def initialize
        @store = {} of String => JSON::Any
        @changed = Set(String).new
        @return_only_changed = false
        @initialization_completed = false
      end

      def get(key : String) : JSON::Any?
        @store[key]?
      end

      def set(key : String, value : T) : Nil forall T
        @store[key] = JSON::Any.new(value.to_s)
        @changed.add(key)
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
        ""
      end

      def unsubscribe(subscription_id : String)
      end

      def clear
        @store.clear
        @changed.clear
      end
    end
  end
end
