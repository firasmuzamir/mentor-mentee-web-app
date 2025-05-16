# Allowing RSpec access to the sinatra session and utils for redirects
def session
  last_request.env['rack.session']
end

def assert_redirect(route)
  follow_redirect!
  expect(last_request.url).to eq("http://example.org/#{route}")
  expect(last_response.ok?).to be true
end

# Since capybara doesn't use the Rack::MockResponse, no "requests" have been sent
# This works even when using capybara `visit` and will follow all redirects
def assert_capybara_redirect(route)
  expect(page).to have_current_path(route)
end

# model should be a model class, and block is the code which should create the record

# Helper function which asserts a length change for number of records
def assert_model_dataset_changed(model, change, &block)
  start_length = model.all.length
  block.call
  expect(model.all.length).to eq(start_length + change)
end

def assert_record_created(model, &)
  assert_model_dataset_changed(model, 1, &)
end

def assert_no_record_created(model, &)
  assert_model_dataset_changed(model, 0, &)
end

def assert_record_deleted(model, &)
  assert_model_dataset_changed(model, -1, &)
end

def assert_property_unchanged(obj, accessor, &block)
  # Convert string to symbol to ensure correct format
  method_symbol = accessor.to_s.to_sym

  # Check if getter method exists on `obj`
  raise ArgumentError, "Object #{obj} does not respond to #{method_symbol}!" unless obj.respond_to?(method_symbol)

  # Get initial value with the method call
  initial_value = obj.public_send(method_symbol)
  block.call
  # Assert that after the block, value hasn't changed
  if initial_value.nil?
    expect(obj.public_send(method_symbol)).to be_nil
  else
    expect(obj.public_send(method_symbol)).to eq(initial_value)
  end
end

def assert_property_changed(obj, accessor, &block)
  method_symbol = accessor.to_s.to_sym

  raise ArgumentError, "Object #{obj} does not respond to #{method_symbol}!" unless obj.respond_to?(method_symbol)

  initial_value = obj.public_send(method_symbol)
  block.call
  # Assert that after the block, value has changed
  if initial_value.nil?
    expect(obj.public_send(method_symbol)).not_to be_nil
  else
    expect(obj.public_send(method_symbol)).not_to eq(initial_value)
  end
end

# Used in acceptance tests only to authenticate various user types
def sign_in_admin
  visit "/adminlogin"
  fill_in "email", with: "admin@test.com"
  fill_in "password", with: "admin1"
  click_on "Submit"

  # Ensure login was successful
  assert_capybara_redirect("/admin-dashboard")
end

def sign_in_mentee(mentee_id)
  email = mentee_id == 1 ? "mentee@test.com" : "mentee#{mentee_id}@test.com"
  visit "/login"
  fill_in "email", with: email
  fill_in "password", with: "mentee#{mentee_id}"
  click_on "Submit"

  # Ensure login was successful
  assert_capybara_redirect("/profile")
end

def sign_in_mentor
  visit "/login"
  fill_in "email", with: "mentor@test.com"
  fill_in "password", with: "mentor1"
  click_on "Submit"

  assert_capybara_redirect("/profile")
end

enable :sessions

def populate_db
  sql_content = File.read("db/setup.sql")

  # Splits each query in file
  sql_content.split(';').each do |statement|
    # Run each query in setup.sql
    DB.run(statement.strip)
  end
end

# Finds all models and clears any data they still have
def clear_db
  Sequel::Model.descendants.each do |model|
    model.dataset.delete
  end
end

# Runs before test suite to populate database
def spec_before
  clear_db
  populate_db
end
