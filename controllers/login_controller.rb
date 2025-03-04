get "/login" do
  erb :login
end

post "/login" do
  @email = params.fetch("email", "")
  @password = params.fetch("password", "")
  @err = nil

  begin 
    session["user"] = User.authenticate(@email, @password)
    puts "Authenticated!!"
    redirect "/"
  rescue CredentialError
    @err = "Username/Password combination incorrect"
  end

  erb :login
end

post "/logout" do
  session.clear
  redirect "/"
end

