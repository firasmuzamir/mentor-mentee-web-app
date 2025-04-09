get "/matching" do
  @user_using = session["user"]

  if @user_using.is_mentee?

    @mentee = Mentee.from_user(@user_using)

    mentor = @mentee.get_mentor

    if mentor.nil? then
      if @mentee.on_wl?
        @title = "Waiting"
        erb :'matching_page/on_wl'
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
    else
      # check the number is a valid one in the array
      if @num >= @users_to_display.count then
        redirect "/matching?number=0"
      elsif @num < 0
        redirect "/matching?number=#{@users_to_display.count - 1}"
      end
      
      @mentor = mentor

      @title = "Mentor"
      erb :'matching_page/my_mentor'
    end

  elsif @user_using.is_mentor?
    # if this user has the maximum mentees,
    # get their first associated mentee then load that one
    # by redirecting to load_mentees
    # else

    @mentor = Mentor.from_user(@user_using)

    num_param = params.fetch("number", nil)

    if num_param.nil?
      session[:user_index] = 0 if session[:user_index].nil?
    else
      session[:user_index] = num_param.to_i
    end

    waiting_param = params.fetch("wl", nil)

    if waiting_param.nil?
      session[:viewing_waiting] = false if session[:viewing_waiting].nil?
    else
      session[:viewing_waiting] = waiting_param == 'true'
    end

    @waiting_list = session[:viewing_waiting]

    @users_to_display = if @waiting_list
                          Mentee.waiting_list
                        else
                          @mentor.get_requested
                        end

    # Adjoint Mentee-User so that the view can display bio
    @current_mentee = User.from_mentee(@users_to_display[session[:user_index]])

    @can_increment = session[:user_index] < @users_to_display.count - 1
    @can_decrement = session[:user_index] > 0

    # Ensuring that preserved index is in bounds for the array
    # If you had 3 requests, and 2 on the waiting list, this would be out of range once you switch
    session[:user_index] = [session[:user_index], @users_to_display.count - 1].min

    # check is valid mentee / person?
    # throw error
    # else
    @title = "Matching"
    erb :'matching_page/mentor_match_mentee'
  else
    # error
    puts "not a valid user"
  end
end

get "/matching/my_mentees" do
  num_param = params.fetch("number", nil)

  if num_param.nil?
    session[:user_index] = 0 if session[:user_index].nil?
  else
    session[:user_index] = num_param.to_i
  end

  current_mentor = Mentor.from_user(session[:user])

  # Gets the current mentors list of mentees, as Mentee adjoined Users
  @users_to_display = current_mentor.get_mentees.map { |mentee| User.from_mentee(mentee) }

  session[:user_index] = [session[:user_index], @users_to_display.count - 1].min

  @current_mentee = @users_to_display[session[:user_index]]

  @can_increment = session[:user_index] < @users_to_display.count - 1
  @can_decrement = session[:user_index] > 0

  if !@user_using.is_mentor? then
    #error as not a mentor
  end

  mentor = Mentor.from_user(@user_using)

  @users_to_display = mentor.get_mentees

  @num = params.fetch("number", nil)

  if @num.nil? then
    @num = @users_to_display.count == 0 ? nil : rand(0..@users_to_display.count - 1)

    redirect "/matching/my_mentees?number=#{@num}"
  else
    @num = @num.to_i

    if @num >= @users_to_display.count
      redirect "/matching/my_mentees?number=0"
    elsif @num < 0
      redirect "/matching/my_mentees?number=#{@users_to_display.count - 1}"
    end

    @title = "Mentees"
    erb :'matching_page/current_mentees'
  end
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

# Distinguished from the others, as this is for the my_mentees page
post "/matching/prev_mentee" do
  prev_index = session[:user_index] - 1
  redirect "/matching/my_mentees?number=#{prev_index}"
end

post "/matching/next_mentee" do
  next_index = session[:user_index] + 1
  redirect "/matching/my_mentees?number=#{next_index}"
end

post "/matching/request" do
  MatchingRequest.create_match_request(session[:user].id, params[:mentor_id])
  redirect back
end

# Redirecting with a get method from the button doesn't capture the param changes
# so an additional post route with a redirect fixes the problem
# Also, since num is stored in the session, it won't need to select a new number
post "/matching/view_waiting" do
  redirect "/matching?wl=true"
end

post "/matching/view_requests" do
  redirect "/matching?wl=false"
end
