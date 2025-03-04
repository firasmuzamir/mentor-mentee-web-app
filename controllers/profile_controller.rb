get "/profile" do
  redirect "/login" if session["user"].nil?
  @user = session["user"];
  erb :profile
end
