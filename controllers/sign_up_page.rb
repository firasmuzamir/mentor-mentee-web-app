# This is a route for rendering the sign-up page
get '/signup' do
  @title = "Signup"
  erb :sign_up_page
end

# This is the post request for handling form submission
post '/signup' do
  if params["terms"]
    if params['password'] == params['confirm_password']
      # if passwords matches stores the input from user
      user = User.new
      if str_email_address?(params['email'])
        user.email = params['email']
      else
        flash[:error] = "Invalid email entered, make sure it is spelled correctly"
        logger.info "Display name was either empty, or contained numbers or symbols"
        redirect "/signup"
      end
      begin
        user.display_name = params['username']
      rescue NameError
        flash[:error] = "Invalid display name, make sure you don't enter symbols or numbers, and that it isn't empty"
        logger.info "Display name was either empty, or contained numbers or symbols"
        redirect "/signup"
      end
      user.password = hash_password(params['password'])
      user.user_type = params["mentor"] ? 0 : 1 # Checkbox in form corresponds with id in user_type table

      if User.valid_password?(params['password'])
        user.save_changes
        user_type = params["mentor"] ? "mentor" : "mentee"
        logger.info "Created a new #{user_type} account with id: #{user.id}, email: #{user.email} and username: #{user.display_name}"
        Notification.send_signup_notif(user.id)

        # TODO! make this require admin confirmation
        if params["mentor"]
          mentor = Mentor.new
          mentor.id = user.id
          mentor.save_changes
        else
          mentee = Mentee.new
          mentee.id = user.id
          mentee.unmatched_since = Date.today.strftime('%d-%m-%Y')
          mentee.save_changes
        end

        redirect '/login'
      else
        flash[:error] =
          "Passwords need 8+ characters, an uppercase and lowercase letter, a number, and one of these '!@#$%^&*' special characters"
        logger.info "Password security rejected in signup page"
        redirect "/signup"
      end
    else
      logger.info "Passwords entered in signup page do not match"
      flash[:error] = "Passwords do not match."
      redirect "/signup"
    end
  else
    logger.info "User did not agree to T&Cs in signup page"
    flash[:error] = "You must agree to the T&Cs in order to create an account"
    redirect "/signup"
  end
end
