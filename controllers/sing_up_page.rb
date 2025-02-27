# This is a route for rendering the sign-up page
get '/signup' do
  erb :sign_up_page
end

# This is the post request for handling form submission
post '/signup' do
  email = params['email']
  username = params['username']
  password = params['password']
  confirm_password = params['confirm_password']

  if password != confirm_password
    # If the passwords don't match, show an error message
    error_message = "Passwords do not match"
  else
    # Process the form (e.g., save the user data to a database)
    # Redirect or show a success message
    redirect '/profile' # Or whatever path you want to follow after successful sign-up
  end
end