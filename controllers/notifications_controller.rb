get "/notifications" do
  check_login
  @title = "Notifications"
  erb :notifications
end
