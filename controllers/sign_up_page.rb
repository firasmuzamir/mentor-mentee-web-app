# This is a route for rendering the sign-up page
get '/signup' do
  @title = "Signup"
  erb :sign_up_page
end

# This is the post request for handling form submission
post '/signup' do
  # if passswords does not match produces error message
  if params['password'] == params['confirm_password']
    # if passwords matches stores the input from user
    # @email = params['email']
    # @username = params['username']
    # @confirm_password = params['confirm_password']

    user = User.new
    user.email = params['email']
    user.display_name = params['username']
    user.password = params['password'] # Should be hashed in production
    user.user_type = params["mentor"] ? "mentor" : "mentee" # Checkbox in form

    user.save_changes
    redirect '/'
  else
    @error = "Passwords do not match."

    @title = "Signup"
    
    logger.warn @error
    return erb :sign_up_page
  end
end
