# This is a route for rendering the sign-up page
get '/admincreation' do
  @title = "Admin Creation"
  erb :admincreation
end

# This is the post request for handling form submission
post '/admincreation' do
  # if passswords does not match produces error message
  if params['password'] == params['confirm_password']

    user = User.new
    user.email = params['email']
    user.display_name = params['username']
    user.password = hash_password(params['password'])
    user.save_changes

    # TODO! make this require manual verification before user becomes an admin
    admin = Admin.new
    admin.id = user.id
    admin.save_changes

    redirect '/adminlogin'

  else
    flash[:error] = "Passwords do not match."
    @title = "Admin Creation"
    logger.warn @error
    return erb :admincreation
  end
end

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
      admin = Admin.where(id: session["admin"].id).first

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
      admin.password = new_password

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
