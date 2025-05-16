get "/login" do
  erb :login
end

post "/login" do
  @email = params.fetch("email", "")
  @password = params.fetch("password", "")

  begin
    user = User.authenticate(@email, @password)
    unless user.mentee? || user.mentor?
      logger.info "Invalid Credentials entered, tried signing in with an admin email in the regular login page"
      flash[:error] = "Login error: The email provided is an admin account, try the 'adminlogin' page"
      redirect "/login"
    end

    flash[:success] = "Logged in!"
    logger.info "Successfuly logged in user with id: #{current_user_id}"
    session[:user] = user
    redirect '/profile'
  rescue CredentialError => e
    logger.info "Invalid Credentials entered, caught: #{e.message}"
    flash[:error] = "Login error: #{e.message}"
    redirect "/login"
  end
end

post "/logout" do
  logger.info "Logging out user with id: #{current_user_id}, and clearing session"
  session.clear
  redirect "/home"
end
