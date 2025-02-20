get "/profile" do
  user = params[:user];
  if user.nil? then
    @err = "Invalid user type, please choose from mentor, mentee, or admin."
    erb :error
  else
    if user.downcase == "mentor" then
      @user_type = :Mentor
    elsif user.downcase == "mentee" then
      @user_type = :Mentee
    elsif user.downcase == "admin" then
      @user_type = :Admin
    end
    erb :profile
  end
end