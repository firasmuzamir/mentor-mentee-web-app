get "/matching" do
  check_login
  @user_using = session["user"]

  # TODO! split each distinct page to its own function for readability.
  if @user_using.mentee?

    @mentee = Mentee.from_user(@user_using)

    mentor = @mentee.mentor

    if mentor.nil?
      if @mentee.on_wl?
        @title = "Waiting"
        erb :'matching_page/on_wl'
      else
        num_param = params.fetch("number", nil)

        if num_param.nil?
          session[:user_index] = 0 if session[:user_index].nil?
        else
          session[:user_index] = num_param.to_i
        end

        session[:user_index] = session[:user_index].to_i

        @users_to_display = User.all_mentors

        if @users_to_display.empty?
          @current_mentor = nil
          @title = "Matching"
          return erb :'matching_page/mentee_match_mentor' # Used return to end the method here
        end

        # Make sure any mentors who have reached max capacity are removed
        @users_to_display.reject! { |user| Mentor.from_user(user).max_mentees_reached? }

        @current_mentor_user = @users_to_display[session[:user_index]]
        @current_mentor = Mentor.from_user(@current_mentor_user)
        @flags = Flag.user_flags(@current_mentor.id)
        @badge_date = @current_mentor.experienced_mentor_since

        @can_increment = session[:user_index] < @users_to_display.count - 1
        @can_decrement = session[:user_index].positive?

        if MatchingRequest.request_exists(current_user_id, @current_mentor.id)
          @request_button_text = "Requested"
          @request_button_modifiers = 'disabled class="disabled-button"'
        elsif MatchedUser.match_exists(current_user_id, @current_mentor.id)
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
      @mentor = User.from_mentor(mentor)
      @flags = Flag.user_flags(@mentor.id)
      @badge_date = mentor.experienced_mentor_since

      if WithdrawRequest.request_exists(session[:user].id, @mentor.id)
        @withdraw_button_text = "Withdraw Requested"
        @withdraw_button_modifiers = 'disabled class="disabled-button"'
      else
        @withdraw_button_text = "Withdraw"
        @withdraw_button_modifiers = ''
      end

      @title = "Mentor"
      erb :'matching_page/my_mentor'
    end

  elsif @user_using.mentor?
    @mentor = Mentor.from_user(@user_using)

    # Check this mentor doesn't already have the maximum amount of mentees
    redirect "/matching/my_mentees?at_max=true" if @mentor.max_mentees_reached?

    num_param = params.fetch("number", nil)

    # TODO! write a function for mapping nil values with defaults, used for this parameter setting elsewhere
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
                          @mentor.requested
                        end

    if @users_to_display.empty?
      @current_mentee = nil
      @title = "Matching"
      return erb :'matching_page/mentor_match_mentee' # Used return to end the method here
    end

    # Ensuring that preserved index is in bounds for the array
    # If you had 3 requests, and 2 on the waiting list, this would be out of range once you switch
    session[:user_index] = [session[:user_index], @users_to_display.count - 1].min

    @can_increment = session[:user_index] < @users_to_display.count - 1
    @can_decrement = session[:user_index].positive?

    # Adjoint Mentee-User so that the view can display bio
    @current_mentee = User.from_mentee(@users_to_display[session[:user_index]])
    @flags = Flag.user_flags(@current_mentee.id)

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
  check_login
  num_param = params.fetch("number", nil)

  # TODO! Another candidate for nil mapping
  if num_param.nil?
    session[:user_index] = 0 if session[:user_index].nil?
  else
    session[:user_index] = num_param.to_i
  end

  current_mentor = Mentor.from_user(session[:user])

  # Gets the current mentors list of mentees, as Mentee adjoined Users
  @users_to_display = current_mentor.mentees.map { |mentee| User.from_mentee(mentee) }

  session[:user_index] = [session[:user_index], @users_to_display.count - 1].min

  @max_mentees_reached = params.fetch("at_max", nil) == "true"

  @current_mentee = @users_to_display[session[:user_index]]
  @flags = Flag.user_flags(@current_mentee.id) unless @current_mentee.nil?

  @can_increment = session[:user_index] < @users_to_display.count - 1
  @can_decrement = session[:user_index].positive?

  @title = "Mentees"
  erb :'matching_page/current_mentees'
end

# Post routes used so users cannot increment past the size of array and cause an out of bounds error
post "/matching/prev" do
  # TODO! Nil mapping
  prev_index = if session[:user_index]
                 session[:user_index] - 1
               else
                 0
               end
  redirect "/matching?number=#{prev_index}"
end

post "/matching/next" do
  next_index = if session[:user_index]
                 session[:user_index] + 1
               else
                 0
               end
  redirect "/matching?number=#{next_index}"
end

# Distinguished from the others, as this is for the my_mentees page
post "/matching/prev_mentee" do
  prev_index = if session[:user_index]
                 session[:user_index] - 1
               else
                 0
               end
  max_mentees_reached = params.fetch("at_max", nil) == "true"
  redirect "/matching/my_mentees?number=#{prev_index}&at_max=#{max_mentees_reached}"
end

post "/matching/next_mentee" do
  next_index = if session[:user_index]
                 session[:user_index] + 1
               else
                 0
               end
  max_mentees_reached = params.fetch("at_max", nil) == "true"
  redirect "/matching/my_mentees?number=#{next_index}&at_max=#{max_mentees_reached}"
end

post "/matching/request" do
  message = params["application_message"]

  MatchingRequest.create_match_request(session[:user].id, params[:mentor_id], message)
  logger.info "Creating a match request between mentee with id #{current_user_id} and mentor with id #{params[:mentor_id]}"
  redirect back
end

post "/matching/accept" do
  if session[:viewing_waiting]
    WaitingUser.take_on(params[:mentee_id], session[:user].id)
    logger.info "Mentor with id #{session[:user].id} took on mentee with id #{params[:mentee_id]} from waiting list"
  else
    MatchingRequest.confirm_request(params[:mentee_id], session[:user].id)
    logger.info "Confirmed a match request between mentee with id #{params[:mentee_id]} and mentor with id #{session[:user].id}"
  end
  redirect back
end

post "/matching/reject" do
  MatchingRequest.where(mentee_id: params[:mentee_id]).delete
  logger.info "Denied a match request between mentee with id #{params[:mentee_id]} and mentor with id #{session[:user].id}"
  redirect back
end

post "/matching/report" do
  message = params["report_reason"]

  ReportedUser.create_report(params[:id], message)
  logger.info "Created a report with id #{params[:id]} and message #{message}"
  redirect back
end

post "/matching/withdraw" do
  message = params["withdraw_reason"]

  WithdrawRequest.create_withdraw_request(session[:user].id, params[:id], message)
  logger.info "Mentor with id #{session[:user].id} requested to withdraw from mentee with id #{params[:id]} with reason #{message}"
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
