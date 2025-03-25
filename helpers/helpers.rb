require_relative "validation"
require_relative "auth"
# Add more "require" statements for your helpers here

# Register helpers with Sinatra
helpers do
  # This is so that we get to use the "h" method in views
  include ERB::Util

  # This is so that we include useful validation methods
  include Validation

  # Custom authorization helpers
  include Auth

  # Add your own helper modules to this file
  require_if_exist "helpers/local_helpers"
end
