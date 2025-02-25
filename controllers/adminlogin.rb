get "/adminlogin" do
  erb :adminlogin
end

post "/login" do
  @username = params.fetch("username", "")
  @password = params.fetch("password", "")
  @error = nil

  if @username == "user" && @password == "pass"
    session["logged_in"] = true
    redirect "/"
  else
    @error = "Username/Password combination incorrect"
  end

  # erb :admin_dashboard
end

get "/logout" do
  session.clear
  erb :logout
end
