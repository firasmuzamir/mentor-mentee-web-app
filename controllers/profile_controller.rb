get "/profile" do
  redirect "/login" if session["user"].nil?
  @user = session["user"]

  @title = "Profile"
  erb :profile
end

post "/store-username" do
  display_name = params["username"]

  # Writing to database
  begin valid_name?(display_name)
    logger.info "Updating a username"
    session["user"].update(display_name: display_name)
  rescue NameError => e
    flash[:error] = "Invalid Username: #{e}"
  end
  redirect "/profile"
end

post "/store-image" do
  profile_image = params["image"]
  save_img = "./public/images/user_pfp"

  begin 
    valid_image?(profile_image)
    filename = profile_image[:filename]
    save_path = File.join(save_img, filename)

    File.open(save_path, "wb") do |f|
      f.write(profile_image[:tempfile].read)
    end

    logger.info "Updating a users pfp"
    image = "/images/user_pfp/#{filename}"
    session["user"].update(profile_image: image)

 rescue ImageError => e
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

