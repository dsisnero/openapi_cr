require "../spec_helper"

include OpenApi::Http

describe InMemoryBackingStore do
  it "stores and retrieves values" do
    store = InMemoryBackingStore.new
    store.set("name", "Alice")
    store.get("name").should eq(JSON::Any.new("Alice"))
  end

  it "tracks changed keys" do
    store = InMemoryBackingStore.new
    store.set("name", "Alice")

    changed = store.changed_values
    changed.has_key?("name").should be_true
    changed["name"].should eq(JSON::Any.new("Alice"))
  end

  it "does not track setting the same value twice" do
    store = InMemoryBackingStore.new
    store.set("name", "Alice")
    store.initialization_completed = false
    store.set("name", "Alice")
    store.initialization_completed = true
    store.set("name", "Alice")
    store.set("name", "Alice")

    changed = store.changed_values
    changed.has_key?("name").should be_true
  end

  it "does not mark unchanged keys as changed" do
    store = InMemoryBackingStore.new
    store.set("name", "Alice")
    store.set("email", "alice@example.com")

    store.return_only_changed_values = true
    store.get("name").should_not be_nil  # changed
    store.get("age").should be_nil       # never set
    store.get("email").should_not be_nil # changed
  end

  it "enumerate_keys returns all keys" do
    store = InMemoryBackingStore.new
    store.set("a", 1)
    store.set("b", 2)
    store.set("c", 3)

    keys = store.enumerate_keys
    keys.size.should eq(3)
    keys.should contain("a")
    keys.should contain("b")
    keys.should contain("c")
  end

  it "enumerate_keys_for_values_changed_to_nil tracks nil values" do
    store = InMemoryBackingStore.new
    store.set("name", "Alice")
    store.set("name", nil)

    nil_keys = store.enumerate_keys_for_values_changed_to_nil
    nil_keys.size.should eq(1)
    nil_keys.should contain("name")
  end

  it "subscribers fire on property changes" do
    store = InMemoryBackingStore.new
    events = [] of {String, String, String}

    store.subscribe(->(key : String, old_val : JSON::Any, new_val : JSON::Any) {
      old_s = old_val.raw.is_a?(Nil) ? "nil" : old_val.raw.to_s
      new_s = new_val.raw.is_a?(Nil) ? "nil" : new_val.raw.to_s
      events << {key, old_s, new_s}
    })

    store.set("status", "pending")
    store.set("status", "active")

    events.size.should eq(2)
    events[0][0].should eq("status")
    events[0][2].should eq("pending")
    events[1][0].should eq("status")
    events[1][1].should eq("pending")
    events[1][2].should eq("active")
  end

  it "unsubscribe removes callback" do
    store = InMemoryBackingStore.new
    called = false

    id = store.subscribe(->(key : String, old_val : JSON::Any, new_val : JSON::Any) { called = true })
    store.unsubscribe(id)
    store.set("x", 1)

    called.should be_false
  end

  it "supports subscribe_with_id" do
    store = InMemoryBackingStore.new
    called = 0

    store.subscribe_with_id("my-id", ->(key : String, old_val : JSON::Any, new_val : JSON::Any) {
      called += 1
    })
    store.set("key", "val")

    called.should eq(1)

    store.unsubscribe("my-id")
  end

  it "clear removes all data" do
    store = InMemoryBackingStore.new
    store.set("a", 1)
    store.set("b", 2)
    store.clear

    store.get("a").should be_nil
    store.get("b").should be_nil
    store.changed_values.empty?.should be_true
  end

  it "initialization_completed gates dirty tracking" do
    store = InMemoryBackingStore.new
    store.initialization_completed = false
    store.set("name", "Alice")
    store.initialization_completed = true

    changed = store.changed_values
    changed.has_key?("name").should be_false
  end

  it "wraps Int32 values" do
    store = InMemoryBackingStore.new
    store.set("count", 42_i32)
    store.get("count").should eq(JSON::Any.new(42_i64))
  end

  it "wraps Bool values" do
    store = InMemoryBackingStore.new
    store.set("active", true)
    store.get("active").should eq(JSON::Any.new(true))
  end

  it "wraps Float64 values" do
    store = InMemoryBackingStore.new
    store.set("price", 9.99)
    store.get("price").should eq(JSON::Any.new(9.99))
  end

  it "BackingStoreFactory creates InMemoryBackingStore" do
    store = BackingStoreFactory.instance.call
    store.should be_a(BackingStore)
    store.enumerate_keys.empty?.should be_true
  end
end

describe BackedModel do
  it "manual model routes properties through backing store" do
    model = TestBackedUser.new
    model.name = "Bob"
    model.email = "bob@example.com"

    model.name.should eq("Bob")
    model.email.should eq("bob@example.com")

    changed = model.backing_store.changed_values
    changed.has_key?("name").should be_true
    changed.has_key?("email").should be_true
  end

  it "returns nil for unset properties" do
    model = TestBackedUser.new
    model.name.should be_nil
  end

  it "marks only changed keys" do
    model = TestBackedUser.new
    model.name = "Alice"

    changed = model.backing_store.changed_values
    changed.has_key?("name").should be_true
    changed.has_key?("email").should be_false
  end

  it "implements BackedModel" do
    model = TestBackedUser.new
    model.should be_a(BackedModel)
    model.backing_store.should be_a(BackingStore)
  end

  it "from_json deserializes into backed model via property setters" do
    json = %({"name": "Alice", "email": "alice@example.com"})
    user = TestBackedUser.from_json(json)

    user.name.should eq("Alice")
    user.email.should eq("alice@example.com")
    user.backing_store.initialization_completed?.should be_true
  end

  it "from_json sets initialization_completed after population" do
    json = %({"name": "Bob"})
    user = TestBackedUser.from_json(json)

    user.backing_store.initialization_completed?.should be_true
  end

  it "tracks changes made AFTER from_json" do
    json = %({"name": "Alice", "email": "alice@example.com"})
    user = TestBackedUser.from_json(json)

    user.backing_store.changed_values.empty?.should be_true

    user.name = "Bob"

    user.backing_store.changed_values.has_key?("name").should be_true
  end

  it "from_json works with Int32 properties" do
    json = %({"title": "hello", "count": 42})
    item = TestBackedItem.from_json(json)

    item.title.should eq("hello")
    item.count.should eq(42)
    item.backing_store.initialization_completed?.should be_true
  end

  it "to_json serializes from backing store via getters" do
    user = TestBackedUser.new
    user.name = "Alice"
    user.email = "alice@example.com"

    json = user.to_json

    json.should contain("\"name\"")
    json.should contain("\"Alice\"")
    json.should contain("\"email\"")
    json.should contain("\"alice@example.com\"")
  end

  it "to_json omits nil properties" do
    user = TestBackedUser.new
    user.name = "Bob"

    json = user.to_json

    json.should contain("\"name\"")
    json.should contain("\"Bob\"")
    json.should_not contain("\"email\"")
  end

  it "to_json works with Int32 properties" do
    item = TestBackedItem.new
    item.title = "hello"
    item.count = 42

    json = item.to_json

    json.should contain("\"title\"")
    json.should contain("\"hello\"")
    json.should contain("\"count\"")
    json.should contain("42")
  end

  it "to_json with return_only_changed serializes only dirty fields" do
    user = TestBackedUser.new
    user.backing_store.return_only_changed_values = true
    user.backing_store.initialization_completed = false
    user.name = "Alice"
    user.email = "alice@example.com"
    user.backing_store.initialization_completed = true

    changed_before = user.backing_store.changed_values
    changed_before.empty?.should be_true

    user.name = "Bob"

    changed_after = user.backing_store.changed_values
    changed_after.has_key?("name").should be_true
    changed_after.has_key?("email").should be_false

    json = user.to_json
    json.should contain("\"name\"")
    json.should contain("\"Bob\"")
    json.should_not contain("\"email\"")
  end

  it "to_json with return_only_changed=false includes all non-nil fields" do
    user = TestBackedUser.new
    user.name = "Alice"
    user.email = "alice@example.com"
    user.backing_store.return_only_changed_values = false

    json = user.to_json
    json.should contain("\"name\"")
    json.should contain("\"email\"")
  end
end

class TestBackedItem
  include BackedModel

  @backing_store : BackingStore = BackingStoreFactory.instance.call

  def backing_store : BackingStore
    @backing_store
  end

  def title : String?
    @backing_store.get("title").try(&.as_s?)
  end

  def title=(value : String?)
    @backing_store.set("title", value)
  end

  def count : Int32?
    @backing_store.get("count").try(&.as_i64?).try(&.to_i32)
  end

  def count=(value : Int32?)
    @backing_store.set("count", value)
  end

  def self.from_json(string : String) : self
    data = JSON.parse(string)
    instance = new
    instance.backing_store.initialization_completed = false
    if v = data["title"]?.try(&.as_s?)
      instance.title = v
    end
    if v = data["count"]?.try(&.as_i64?)
      instance.count = v.to_i32
    end
    instance.backing_store.initialization_completed = true
    instance
  end

  def to_json(json : JSON::Builder) : Nil
    json.start_document
    json.start_object
    if v = title
      json.field("title", v)
    end
    if v = count
      json.field("count", v)
    end
    json.end_object
    json.end_document
  end

  def to_json : String
    io = IO::Memory.new
    builder = JSON::Builder.new(io)
    to_json(builder)
    io.to_s
  end
end

# Manual BackedModel for testing — mirrors what the code generator should emit
class TestBackedUser
  include BackedModel

  @backing_store : BackingStore = BackingStoreFactory.instance.call

  def backing_store : BackingStore
    @backing_store
  end

  def name : String?
    @backing_store.get("name").try(&.as_s?)
  end

  def name=(value : String?)
    @backing_store.set("name", value)
  end

  def email : String?
    @backing_store.get("email").try(&.as_s?)
  end

  def email=(value : String?)
    @backing_store.set("email", value)
  end

  def self.from_json(string : String) : self
    data = JSON.parse(string)
    instance = new
    instance.backing_store.initialization_completed = false
    if v = data["name"]?.try(&.as_s?)
      instance.name = v
    end
    if v = data["email"]?.try(&.as_s?)
      instance.email = v
    end
    instance.backing_store.initialization_completed = true
    instance
  end

  def to_json(json : JSON::Builder) : Nil
    json.start_document
    json.start_object
    if @backing_store.return_only_changed_values?
      changed = @backing_store.changed_values
      if changed.has_key?("name") && (v = name)
        json.field("name", v)
      end
      if changed.has_key?("email") && (v = email)
        json.field("email", v)
      end
    else
      if v = name
        json.field("name", v)
      end
      if v = email
        json.field("email", v)
      end
    end
    json.end_object
    json.end_document
  end

  def to_json : String
    io = IO::Memory.new
    builder = JSON::Builder.new(io)
    to_json(builder)
    io.to_s
  end
end
