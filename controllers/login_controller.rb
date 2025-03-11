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
    redirect '/'
  rescue CredentialError => e
    logger.warn "Invalid Credentials entered"
    flash[:error] = "Login error: #{e}"
    @title = "Login"
    erb :login
  end
end

post "/logout" do
  logger.info "Logging out a user"
  session.clear
  redirect "/"
end
