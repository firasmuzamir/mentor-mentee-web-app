get "/login" do
  erb :login
end

post "/login" do
  @email = params.fetch("email", "")
  @password = params.fetch("password", "")

  begin 
    user = User.authenticate(@email, @password)
    flash[:success] = "Logged in!"
    session["user"] = user
    redirect '/'
  rescue CredentialError => e
    flash[:error] = "Login error: #{e}"
    @title = "Login"
    erb :login
  end
end

post "/logout" do
  session.clear
  redirect "/"
end
