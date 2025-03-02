get "/login" do
  erb :login
end

post "/login" do
  @username = params.fetch("username", "")
  @password = params.fetch("password", "")
  @err = nil

  if @username == "mentee1" && @password == "Sinatra"
    session["user_login"] = :Mentee
    redirect "/"
  elsif @username == "mentor1" && @password == "Sinatra"
    session["user_login"] = :Mentor
    redirect "/"
  elsif @username == "admin1" && @password == "Sinatra"
    session["user_login"] = :Admin
    redirect "/"
  else
    @err = "Username/Password combination incorrect"
  end

  erb :login
end

post "/logout" do
  session.clear
  redirect "/"
end

