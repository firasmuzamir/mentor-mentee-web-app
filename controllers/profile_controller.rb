get "/profile" do
  redirect "/login" if session["user"].nil?
  @user = session["user"]

  @title = "Profile"
  erb :profile
end

post "/store-bio" do
  bio = params["bio"]

  # Writing to database
  begin valid_bio?(bio)
    session["user"].update(bio: bio)
  rescue BioError => e
    flash[:error] = "Invalid Bio: #{e}"
  end
  redirect "/profile"
end