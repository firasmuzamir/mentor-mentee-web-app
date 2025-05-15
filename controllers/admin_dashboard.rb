# Admin change password route // requires session (merged from admin_controller.rb)
get "/admin-dashboard" do
  redirect '/adminlogin' if session[:admin].nil?

  @title = "Admin Dashboard"
  @user = User.from_admin(session[:admin])

  @total_users = defined?(User) ? User.count : "N/A"
  @total_mentors = defined?(Mentor) ? Mentor.count : "N/A"
  @total_mentees = defined?(Mentee) ? Mentee.count : "N/A"

  setting = defined?(Setting) ? Setting.find_by(name: "mentee_limit") : nil
  @current_mentee_limit = setting&.value.to_i.positive? ? setting.value.to_i : 5

  @reported_users = ReportedUser.all.map do |report|
    user = User.find(id: report.id)
    {
      id: user.id,
      report_id: report.report_id,
      email: user.email,
      display_name: user.display_name,
      user_type: UserType.find(user_type: user.user_type)&.type_name,
      reason: report.reason,
      date_issued: report.date_issued
    }
  end

  logger.info "Admin dashboard loaded"
  erb :admin_dashboard
end

# When the submit button is pressed
post "/flag-account" do
  user_id = params["user_id"]
  reason_error = params["flag_reason"]

  begin
    valid_reason?(reason_error)
    logger.info "Inputted flag reason"
  rescue ReasonError => e
    logger.warn "Invalid reason entered"
    flash[:error] = "Invalid reason: #{e.message}"
    redirect "/admin-dashboard"
  end

  flagged = ReportedUser.where(id: user_id).first

  flag = Flag.new
  flag.id = flagged.id
  flag.reason = reason_error
  flag.date_issued = Time.now.strftime("%d-%m-%y")
  flag.save_changes

  # Remove from reported_users
  flagged.destroy

  logger.info "User flagged and removed from reported_users table"

  redirect "/admin-dashboard"
end

get "/flagged-account" do
  @user = User.from_admin(session[:admin])

  @total_users = defined?(User) ? User.count : "N/A"
  @total_mentors = defined?(Mentor) ? Mentor.count : "N/A"
  @total_mentees = defined?(Mentee) ? Mentee.count : "N/A"

  setting = defined?(Setting) ? Setting.find_by(name: "mentee_limit") : nil
  @current_mentee_limit = setting&.value.to_i.positive? ? setting.value.to_i : 5

  @flagged_flags = Flag.all.map do |flag|
    user = User.find(id: flag.id)

    if user.nil?
      logger.info "User #(flag.id) not found"
      next
    end

    {
      id: user.id,
      email: user.email,
      display_name: user.display_name,
      user_type: UserType.find(user_type: user.user_type)&.type_name,
      reason: flag.reason,
      date_issued: flag.date_issued
    }
  end

  logger.info "Flagged users displayed"

  erb :flagged_account
end

post "/unflag-account" do
  user_id = params["user_id"]
  unflag = Flag.where(id: user_id).first

  # Remove from flags
  unflag.destroy

  logger.info "User unflagged"
  redirect "/flagged-account"
end

post "/delete-account" do
  user_id = params["user_id"]
  reason_error = params["delete_reason"]

  begin
    valid_reason?(reason_error)
    logger.info "Inputted delete reason"
  rescue ReasonError => e
    logger.warn "Invalid reason entered"
    flash[:error] = "Invalid reason: #{e.message}"
    redirect "/flagged-account"
  end

  if User.where(id: user_id).any?
    user = User[user_id]
    user.destroy

    # Remove the user from flags
    Flag.where(id: user_id).destroy
  end

  redirect "/flagged-account"
end
