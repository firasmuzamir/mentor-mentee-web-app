get "/login" do
  erb :login
end

post "/login" do
  @email = params.fetch("email", "")
  @password = params.fetch("password", "")

  begin
    user = User.authenticate(@email, @password)
    flash[:success] = "Logged in!"
    logger.info "Successfuly logged in user: #{user.inspect}"
    session["user"] = user
    redirect '/profile'
  rescue CredentialError => e
    logger.warn "Invalid Credentials entered"
    flash[:error] = "Login error: #{e}"
    # using erb causes problems with the flash storage
    # TODO! can this be fixed still using erb? As it preserves data entered
    redirect "/login"
  end
end

post "/logout" do
  logger.info "Logging out a user"
  session.clear
  redirect "/home"
end
