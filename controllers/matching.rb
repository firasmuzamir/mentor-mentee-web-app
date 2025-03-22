get "/matching" do
  @user_using = session["user"]

  if @user_using.is_mentee?
    # if this user is then found on the matched list,
    # get their associated mentor then load that one
    # by redirecting to load_mentor
    # else

    @num = params.fetch("number", nil)

    if @num.nil?
      users = User.where(user_type: 'mentor').all
      rand_num = users.count == 0 ? nil : rand(0..users.count - 1)

      if !rand_num.nil? && users[rand_num]
        redirect "/matching?number=#{rand_num}"
      else
        # error
      end
    else
      @num = @num.to_i

      @users_to_display = User.where(user_type: 'mentor').all

      @title = "Matching"
      erb :'matching_page/mentee_match_mentor'
    end

  elsif @user_using.is_mentor?
    # if this user has the maximum mentees,
    # get their first associated mentee then load that one
    # by redirecting to load_mentees
    # else

    @num = params.fetch("number", nil)
    @waiting_list = params.fetch("wl", false)

    if @num.nil?
      users = User.where(user_type: 'mentee').all # should fetch from waiting list instead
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
      @num = @num.to_i

      @users_to_display = if @waiting_list
                            User.where(user_type: 'mentee').all # should fetch from waiting list instead
                          else
                            User.where(user_type: 'mentee').all # should fetch from waiting to match list instead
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
  @users_to_display = User.where(user_type: 'mentee').all # should fetch from matched list instead
  @num = @users_to_display.count == 0 ? nil : rand(0..@users_to_display.count - 1)

  @title = "Mentees"
  erb :'matching_page/current_mentees'
end

post "/matching/next" do
end

post "/matching/prev" do
end
