get "/matching" do
  @user_using = session["user"]

  if @user_using.is_mentee?
    # if this user is then found on the matched list,
    # get their associated mentor then load that one
    # by redirecting to load_mentor
    # else

    @mentee = Mentee.from_user(@user_using)
    puts @mentee.get_mentor.inspect

    session[:user_index] = params.fetch("number", nil)

    if session[:user_index].nil?
      users = User.mentors
      rand_num = users.count == 0 ? nil : rand(0..users.count - 1)

      if !rand_num.nil? && users[rand_num]
        redirect "/matching?number=#{rand_num}"
      else
        # error
      end
    else
      session[:user_index] = session[:user_index].to_i

      @users_to_display = User.mentors
      @current_mentor_user = @users_to_display[session[:user_index]]
      @current_mentor = Mentor.from_user(@current_mentor_user)

      @can_increment = session[:user_index] < @users_to_display.count - 1
      @can_decrement = session[:user_index] > 0

      if MatchingRequest.request_exists(session[:user].id, @current_mentor.id)
        @request_button_text = "Requested"
        @request_button_modifiers = 'disabled class="disabled-button"'
      elsif MatchedUser.match_exists(session[:user].id, @current_mentor.id)
        @request_button_text = "Matched"
        @request_button_modifiers = 'disabled class="disabled-button"'
      else
        @request_button_text = "Request"
        @request_button_modifiers = ''
      end

      @title = "Matching"
      erb :'matching_page/mentee_match_mentor'
    end

  elsif @user_using.is_mentor?
    # if this user has the maximum mentees,
    # get their first associated mentee then load that one
    # by redirecting to load_mentees
    # else

    @mentor = Mentor.from_user(@user_using)
    puts @mentor.get_mentees.inspect

    session[:user_index] = params.fetch("number", nil)
    @waiting_list = params.fetch("wl", false)

    if session[:user_index].nil?
      users = User.mentees # should fetch from waiting list instead
      rand_num = users.count == 0 ? nil : rand(0..users.count - 1)

      if !rand_num.nil? && users[rand_num]
        if params.fetch("wl", false)
          redirect "/matching?number=#{rand_num}&wl=false"
        else
          redirect "/matching?number=#{rand_num}&wl=true"
        end
      else
        # error
        puts "user doesn't exist"
      end
    else
      session[:user_index] = session[:user_index].to_i

      @users_to_display = if @waiting_list
                            User.mentees # should fetch from waiting list instead
                          else
                            User.mentees # should fetch from waiting to match list instead
                          end

      # check is valid mentee / person?
      # throw error
      # else
      @title = "Matching"
      erb :'matching_page/mentor_match_mentee'
    end

  else
    # error
    puts "not a valid user"
  end
end

get "/matching/my_mentor" do
end

get "/matching/my_mentees" do
  @users_to_display = User.mentees # should fetch from matched list instead
  session[:user_index] = @users_to_display.count == 0 ? nil : rand(0..@users_to_display.count - 1)

  @title = "Mentees"
  erb :'matching_page/current_mentees'
end

# Post routes used so users cannot increment past the size of array and cause an out of bounds error
post "/matching/prev" do
  prev_index = session[:user_index] - 1
  redirect "/matching?number=#{prev_index}"
end

post "/matching/next" do
  next_index = session[:user_index] + 1
  redirect "/matching?number=#{next_index}"
end

post "/matching/request" do
  MatchingRequest.create_match_request(session[:user].id, params[:mentor_id])
  redirect back
end
