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
    logger.info "Updating a users bio"
    session["user"].update(bio: bio)
  rescue BioError => e
    logger.warn "Invalid Bio entered"
    flash[:error] = "Invalid Bio: #{e}"
  end
  redirect "/profile"
end