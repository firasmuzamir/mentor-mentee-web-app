get "/profile" do
  redirect "/login" if session["user"].nil?
  @user = session["user"]

  @title = "Profile"
  erb :profile
end

post "/store-username" do
  display_name = params["username"]

  # Writing to database
  begin valid_display_name?(display_name)
    session["user"].update(display_name: username)
  rescue BioError => e
    flash[:error] = "Invalid Username: #{e}"
  end
  redirect "/profile"
end

post "/store-picture" do
  profile_image = params["image"]

  # Writing to database
  begin valid_profile_image?(profile_image)
    session["user"].update(profile_image: image) #save into public image file and remove the one previous?
  rescue BioError => e
    flash[:error] = "Invalid image: #{e}"
  end
  redirect "/profile"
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

