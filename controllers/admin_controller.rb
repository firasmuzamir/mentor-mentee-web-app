require_relative '../helpers/admin_controller_helper'
require "securerandom"
include AdminControllerHelper

# This is a route for request create account // does not require session: anyone can get the link
get '/adminrequestaccount' do
  erb :adminrequestaccount
end

post '/adminrequestaccount' do
  admin_email_request = params['admin_email_request'].strip

  if Admin.email_exists2?(admin_email_request)
    flash[:error] = "This email has been used"
    logger.info "Cannot request account for admin with email #{admin_email_request}, they are already an admin"
  elsif AdminEmailRequest.request_exist?(admin_email_request)
    flash[:error] = "This email has already been requested"
    logger.info "Admin has already been requested with email #{admin_email_request}"

  else
    request = AdminEmailRequest.new
    request.email = admin_email_request
    request.save_changes
    flash[:success] = "Request sent!"
    flash[:error] = "Request sent!"
    logger.info "Admin with email #{admin_email_request} successfully requested"
  end

  redirect "/adminrequestaccount"
end

# Ensure admin creation only allows admin users
before '/admincreation' do
  redirect '/adminlogin' if session[:admin].nil?
end

get '/generaterandompassword' do
  session[:generated_password] = SecureRandom.base64(13)
  redirect '/admincreation'
end

get '/admincreation' do
  check_admin_login
  @title = "Admin Creation"
  @admin_email_requests = AdminEmailRequest.all
  @randompassword = session.delete(:generated_password)
  erb :admincreation
end

post '/admincreation' do
  handle_admin_creation(params)
end

# This is a route for admin login  // does not require session: anyone can get the link
get "/adminlogin" do
  erb :adminlogin
end

post "/adminlogin" do
  @email = params.fetch("email", "")
  @password = params.fetch("password", "")

  begin
    admin = Admin.authenticate(@email, @password)
    flash[:success] = "Logged in!"
    logger.info "Successfully logged in admin with id #{current_user_id}"
    session[:admin] = admin
    if admin.login_first_time == 1
      redirect '/adminchangepassword'
    else
      redirect '/admin_dashboard'
    end
  rescue CredentialError => e
    logger.info "Invalid Credentials entered, caught: #{e.message}"
    flash[:error] = "Login error: #{e.message}"
    redirect "/admin_dashboard"
  end
end

# Admin change password route // requires session
before '/adminchangepassword' do
  redirect '/adminlogin' if session[:admin].nil?
end

get "/adminchangepassword" do
  check_admin_login
  erb :adminchangepassword
end

post '/adminchangepassword' do
  handle_admin_password_change(params)
end
