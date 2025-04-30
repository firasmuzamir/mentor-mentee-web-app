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
        @error = "Invalid email entered."

        @title = "Signup"

        logger.warn @error
        return erb :sign_up_page
      end
      begin
        user.display_name = params['username']
      rescue NameError
        @error = "Invalid display name, make sure you don't enter symbols or numbers."

        @title = "Signup"

        logger.warn @error
        return erb :sign_up_page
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
          mentee.save_changes
        end

        redirect '/login'
      else
        @error = "8+ characters, an uppercase, a lowercase letter, a number, and a special character !@#$%^&* needed"
        puts "ERROR OCCURRED #{@error}"

        @title = "Signup"

        logger.warn @error
        return erb :sign_up_page
      end
    else
      logger.warn "Passwords entered in signup page do not match"
      flash[:error] = "Passwords do not match."
      redirect "/signup"
    end
  else
    logger.warn "User did not agree to T&Cs in signup page"
    flash[:error] = "You must agree to the T&Cs in order to create an account"
    redirect "/signup"
  end
end
