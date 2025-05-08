# This is a route for request create account // does not require session: anyone can get the link
get '/adminrequestaccount' do
  erb :adminrequestaccount
end

post '/adminrequestaccount' do
  admin_email_request = params['admin_email_request'].strip

  if Admin.email_exists2?(admin_email_request)
    @error = "This email has been used"
    flash[:error] = @error
    logger.warn @error
  elsif AdminEmailRequest.request_exist?(admin_email_request)
    @error = "This email has already been requested"
    flash[:error] = @error
    logger.warn @error
  else
    request = AdminEmailRequest.new
    request.email = admin_email_request
    request.save_changes
    flash[:success] = "Request sent!"
    @error = "Request sent!"
  end

  erb :adminrequestaccount
end

# This ensure admin creation only allow admin users // TODO requires session: Only logged admins can access
before '/admincreation' do
  if session["admin"].nil?
    redirect '/adminlogin'
  end
end

get '/admincreation' do
  @title = "Admin Creation"
  @admin_email_requests = AdminEmailRequest.all
  erb :admincreation
end

post '/admincreation' do
  email_entered = params['email'].strip
  display_name_entered = params['username']
  password_entered = params['password']
  confirm_password = params['confirm_password']

  # Check if email exists in the AdminEmailRequest table
  admin_email_request = AdminEmailRequest.where(email: email_entered).first

  if password_entered == confirm_password && admin_email_request
    # Create new Admin
    user = User.new
    user.email = params['email']
    user.display_name = params['username']
    user.password = hash_password(params['password'])
    user.save_changes

    # TODO! make this require manual verification before user becomes an admin
    admin = Admin.new
    admin.id = user.id
    admin.save_changes

    # Remove the request
    admin_email_request.delete
    @error = "Admin account successfully created"
    flash[:error] = @error
    logger.warn @error

    redirect '/admincreation'
  else
    if password_entered != confirm_password              
      @error = "Passwords do not match."
      flash[:error] = @error
      logger.warn @error
      redirect '/admincreation'
    elsif !admin_email_request               
      @error = "Email is not on the admin request list."
      flash[:error] = @error
      logger.warn @error
      redirect '/admincreation'
    else              
      @error = "Unknown error."
      flash[:error] = @error
      logger.warn @error
      redirect '/admincreation'
    end

    @admin_email_requests = AdminEmailRequest.all
    return erb :admincreation
  end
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

# This is a route for admin change password // TODO requires session: Only logged admins can access
before '/adminchangepassword' do
  if session["admin"].nil?
    redirect '/adminlogin'
  end
end

get "/adminchangepassword" do
  erb :adminchangepassword
end

post "/adminchangepassword" do
  # Fetch parameters
  new_password = params.fetch("new_password", "")
  confirm_new_password = params.fetch("confirm_new_password", "")

  # Check if passwords match
  if new_password == confirm_new_password
    begin
      # Find the admin using session
      admin = User.where(id: session["admin"].id).first

      # Ensure new password is different
      if admin.password_same?(new_password)
        @error = "New Password must be different from the current password"
        flash[:error] = @error
        logger.warn @error
        redirect '/adminchangepassword'
        return
      end

      # Ensure admin was found
      if admin.nil?
        @error = "Admin not found."
        flash[:error] = @error
        logger.warn @error
        redirect '/adminchangepassword'
        return
      end

      # Update the password
      admin.password = hash_password(new_password)

      # Save the changes
      admin.save_changes
      flash[:success] = "Password updated successfully!"
      redirect '/admin_dashboard'

    rescue StandardError => e
      logger.error "Error updating password: #{e.message}"
      flash[:error] = "An error occurred. Please try again."
      redirect '/adminchangepassword'
    end
  else

    # If passwords don't match show error
    @error = "Passwords do not match."
    flash[:error] = @error
    logger.warn @error
    @title = "Admin Change Password"
    erb :adminchangepassword
  end
end

get "/admin_dashboard" do
  @admin_name = "Admin User"
  @admin_email = "admin@example.com"

  # @user = User.with_pk(session[:admin].id)
  @user = User.mock

  @total_users = defined?(User) ? User.count : "N/A"

  @total_mentors = defined?(Mentor) ? Mentor.count : "N/A"

  @total_mentees = defined?(Mentee) ? Mentee.count : "N/A"

  setting = defined?(Setting) ? Setting.find_by(name: "mentee_limit") : nil
  @current_mentee_limit = setting&.value.to_i.positive? ? setting.value.to_i : 5

  @student_reports = defined?(StudentReport) ? StudentReport.all : []

  erb :admin_dashboard
end
