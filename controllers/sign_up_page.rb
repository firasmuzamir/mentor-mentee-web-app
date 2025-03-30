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
    user.password = hash_password(params['password'])
    user.user_type = params["mentor"] ? 0 : 1 # Checkbox in form corresponds with id in user_type table

    user.save_changes
    redirect '/'
  else
    @error = "Passwords do not match."

    @title = "Signup"

    logger.warn @error
    return erb :sign_up_page
  end

  # error produced if terms and conditions are not agreed to
  unless params["terms"]
    @error = "You must agree to the terms and conditions"

    @title = "Signup"

    logger.warn @error
    return erb :sign_up_page
  end
end
