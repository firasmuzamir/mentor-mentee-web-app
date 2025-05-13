get "/login" do
  erb :login
end

post "/login" do
  @email = params.fetch("email", "")
  @password = params.fetch("password", "")

  begin
    user = User.authenticate(@email, @password)
    flash[:success] = "Logged in!"
    logger.info "Successfuly logged in user with id: #{current_user_id}"
    session[:user] = user
    redirect '/profile'
  rescue CredentialError => e
    logger.info "Invalid Credentials entered, caught: #{e.message}"
    flash[:error] = "Login error: #{e.message}"
    # using erb causes problems with the flash storage
    # TODO! can this be fixed still using erb? As it preserves data entered
    redirect "/login"
  end
end

post "/logout" do
  logger.info "Logging out user with id: #{current_user_id}, and clearing session"
  session.clear
  redirect "/home"
end
