get "/matching" do
  @user_using = session["user"]

  if @user_using.is_mentee?
    # if this user is then found on the matched list,
    # get their associated mentor then load that one
    # by redirecting to load_mentor
    # else

    @id = params.fetch("id", nil)

    if @id.nil?
      users = User.where(user_type: 'mentor').all
      num = users.count == 0 ? nil : rand(0..users.count - 1)

      if !num.nil? && users[num]
        id = users[num].id
        redirect "/matching?id=#{id}"
      else
        # error
        puts "user doesn't exist"
      end
    else # an id has been supplied
      @user_displaying = User.first(id: @id)

      # check is valid mentor / person?
      # throw error
      # else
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

      if @waiting_list
        @users_to_display = User.where(user_type: 'mentee').all # should fetch from waiting list instead
      else
        @users_to_display = User.where(user_type: 'mentee').all # should fetch from waiting to match list instead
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

post "/matching/my_mentor" do
end

post "/matching/my_mentees" do
  erb :'matching_page/current_mentees'
end

post "/matching/next" do
end

post "/matching/prev" do
end
