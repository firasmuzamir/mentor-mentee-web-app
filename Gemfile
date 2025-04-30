source "https://rubygems.org"
gem "sinatra-flash"
gem "time_difference"

# Required for bundle install in CI to run tests
group :test do
  gem 'capybara'
  gem 'require_all'
  gem "rspec"
  gem 'rubocop', '~> 1.74', require: false
  gem 'rubocop-capybara'
  gem 'rubocop-rspec'
  gem 'rubocop-sequel'
  gem 'sequel'
  gem 'simplecov'
  gem 'sqlite3'
end

# Used to run the server
gem "puma", "~> 6.6"
gem "rackup", "~> 2.2"
