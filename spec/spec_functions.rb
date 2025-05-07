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

def add_user_types
  mentor = UserType.new
  mentor.user_type = 0
  mentor.type_name = "Mentor"
  mentor.save_changes

  mentee = UserType.new
  mentee.user_type = 1
  mentee.type_name = "Mentee"
  mentee.save_changes
end

def run_db_setup
  sql_content = File.read("db/setup.sql")

  # Splits each query in file
  sql_content.split(';').each do |statement|
    # Run each query in setup.sql
    DB.run(statement.strip)
  end
end

# DB mocking
def add_mock_user
  # User types need to be added first
  add_user_types

  user = User.mock
  user.save_changes
end

def clear_db
  User.dataset.delete
  UserType.dataset.delete
  Mentee.dataset.delete
  Mentor.dataset.delete
  MatchedUser.dataset.delete
  MatchingRequest.dataset.delete
  WaitingUser.dataset.delete
  Notification.dataset.delete
  NotificationType.dataset.delete

  # Sequel::Model.descendants.each(&:delete_all)
end

# Runs before each test
def spec_before
  clear_db
  run_db_setup
end
