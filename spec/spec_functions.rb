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

enable :sessions

# DB mocking
def add_mock_user
  user = User.mock
  user.save_changes
end

def clear_db
  User.dataset.delete
end

# Runs before each test
def spec_before
  clear_db
  add_mock_user
end
