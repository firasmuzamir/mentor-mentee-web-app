require_relative '../helpers/admin_controller_helper'
include AdminControllerHelper

# This is a route for request create account // does not require session: anyone can get the link
get '/adminrequestaccount' do
  erb :adminrequestaccount
end

post '/adminrequestaccount' do
  admin_email_request = params['admin_email_request'].strip

  if Admin.email_exists2?(admin_email_request)
    @error = "This email has been used"
  elsif AdminEmailRequest.request_exist?(admin_email_request)
    @error = "This email has already been requested"
  else
    request = AdminEmailRequest.new
    request.email = admin_email_request
    request.save_changes
    flash[:success] = "Request sent!"
    @error = "Request sent!"
  end

  flash[:error] = @error if @error
  logger.warn @error if @error

  erb :adminrequestaccount
end

# Ensure admin creation only allows admin users
before '/admincreation' do
  redirect '/adminlogin' if session["admin"].nil?
end

get '/admincreation' do
  @title = "Admin Creation"
  @admin_email_requests = AdminEmailRequest.all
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
    logger.info "Successfully logged in admin: #{admin.inspect}"
    session["admin"] = admin
    redirect '/admin_dashboard'
  rescue CredentialError => e
    logger.warn "Invalid Credentials entered"
    flash[:error] = "Login error: #{e}"
    @title = "Admin Login"
    erb :adminlogin
  end
end

# Admin change password route // requires session
before '/adminchangepassword' do
  redirect '/adminlogin' if session["admin"].nil?
end

get "/adminchangepassword" do
  erb :adminchangepassword
end

post '/adminchangepassword' do
  handle_admin_password_change(params)
end


get "/admin_dashboard" do
  @admin_name = "Admin User"
  @admin_email = "admin@example.com"

  @user = User.mock

  @total_users = defined?(User) ? User.count : "N/A"
  @total_mentors = defined?(Mentor) ? Mentor.count : "N/A"
  @total_mentees = defined?(Mentee) ? Mentee.count : "N/A"

  setting = defined?(Setting) ? Setting.find_by(name: "mentee_limit") : nil
  @current_mentee_limit = setting&.value.to_i.positive? ? setting.value.to_i : 5

  @student_reports = defined?(StudentReport) ? StudentReport.all : []

  erb :admin_dashboard
end
