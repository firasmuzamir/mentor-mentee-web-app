# Gems
require "require_all"
require "sinatra"
require "sinatra/flash"

# Bootstrapping method to only require files/whole directories if they exist
def require_if_exist(file_path)
  abs_file_path = File.expand_path(file_path, __dir__)

  if File.file?("#{abs_file_path}.rb")
    require abs_file_path
  elsif File.directory?(abs_file_path)
    require_all abs_file_path
  end
end

# Require application files and directories
require_if_exist "controllers"
require_if_exist "helpers/helpers"
require_if_exist "db/db"
require_if_exist "models"

# Sessions
configure do
  register Sinatra::Flash
  enable :sessions
  enable :logging
end

configure :development do
  puts "Development server started at [#{Time.now.strftime('%Y-%m-%d %H:%M:%S')}]\n"
  puts "INFO and higher level logs will be shown"
end

configure :production do
  puts "Production server started at [#{Time.now.strftime('%Y-%m-%d %H:%M:%S')}]\n"
  log_path = "#{settings.root}/log/production.log"
  log_file = File.new(log_path, 'a+')
  logger = Logger.new(log_file)

  # Set level to WARN, so that info and debug logs are not shown
  logger.level = Logger::WARN
  puts "Logging to #{log_path}. Only WARN or higher level messages will be logged"

  use Rack::CommonLogger, logger
end
