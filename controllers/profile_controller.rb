get "/profile" do
  check_login
  @user = session[:user]
  @flags = Flag.user_flags(@user.id)
  if @user.mentor?
    @expmentor_since = Mentor.from_user(@user)[:experienced_mentor_since] # nil is not experienced
  end

  @title = "Profile"
  erb :profile
end

post "/store-username" do
  display_name = params["username"]

  # Writing to database
  begin valid_name?(display_name)
        log_valid_user_update("display_name", display_name)
        session[:user].update(display_name: display_name)
  rescue NameError => e
    flash[:error] = "Invalid Username: #{e.message}"
    log_invalid_user_update("display_name", display_name, e.message)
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

    File.binwrite(save_path, profile_image[:tempfile].read)

    log_valid_user_update("profile_image", profile_image)
    image = "/images/user_pfp/#{filename}"
    session[:user].update(profile_image: image)
  rescue ImageError => e
    flash[:error] = "Invalid image: #{e.message}"
    log_invalid_user_update("profile_image", profile_image, e.message)
  end
  redirect "/profile"
end

post "/store-bio" do
  bio = params["bio"]

  # Writing to database
  begin valid_bio?(bio)
        log_valid_user_update("bio", bio)
        session[:user].update(bio: bio)
  rescue BioError => e
    flash[:error] = "Invalid Bio: #{e.message}"
    log_invalid_user_update("bio", bio, e.message)
  end
  redirect "/profile"
end

post "/store-goals" do
  goals = params["goals"]

  # Writing to database
  # TODO! Do we need separate goal validation
  begin valid_bio?(goals)
        log_valid_user_update("goals", goals)
        mentee = Mentee.from_user(session[:user])
        mentee.update(goals: goals)
  rescue BioError => e
    flash[:error] = "Invalid Goals: #{e.message}"
    log_invalid_user_update("goals", goals, e.message)
  end
  redirect "/profile"
end

post "/store-expertise" do
  expertise = params["expertise"]

  # Writing to database
  # TODO! Do we need separate expertise validation
  begin valid_bio?(expertise)
        log_valid_user_update("expertise", expertise)
        mentor = Mentor.from_user(session[:user])
        mentor.update(expertise: expertise)
  rescue BioError => e
    flash[:error] = "Invalid Expertise: #{e.message}"
    log_invalid_user_update("expertise", expertise, e.message)
  end
  redirect "/profile"
end

post "/store-max-mentees" do
  max_mentees = params["max_mentees"]

  # Writing to database
  begin
    mentor_using = Mentor.from_user(session[:user])
    valid_max_mentees?(mentor_using, max_mentees)
    mentor_using.update(max_mentees: max_mentees)
    logger.info "Updating max mentees for mentor with id #{mentor_using.id} to #{max_mentees} mentees"
  rescue MaxMenteeError => e
    logger.info "Invalid max mentees entered: #{e.message}"
    flash[:error] = "Invalid Max: #{e.message}"
  end
  redirect "/profile"
end
