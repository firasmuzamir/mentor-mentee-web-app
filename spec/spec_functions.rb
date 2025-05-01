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
def assert_record_created(model, &block)
  start_length = model.all.length
  block.call
  expect(model.all.length).to eq(start_length + 1)
end

def assert_no_record_created(model, &block)
  start_length = model.all.length
  block.call
  expect(model.all.length).to eq(start_length)
end

def assert_record_deleted(model, &block)
  start_length = model.all.length
  block.call
  expect(model.all.length).to eq(start_length - 1)
end

enable :sessions

def run_db_setup
  sql_content = File.read("db/setup.sql")

  # Splits each query in file
  sql_content.split(';').each do |statement|
    # Run each query in setup.sql
    DB.run(statement.strip)
  end
end

# Finds all models and clears their data
def clear_db
  Sequel::Model.descendants.each do |model|
    model.dataset.delete
  end
end

# Runs before test suite to populate database
def spec_before
  clear_db
  run_db_setup
end
