get "/admin-dashboard" do
  # if @personal == ""
  #  @image = ""
  # @fullname = ""
  #  @age = ""
  #  @course = ""
  #  @email = ""
  #  @number = ""
  # elsif @personal == ""
  # @fullname = ""
  #  @age = ""
  #  @course = ""
  #  @email = ""
  #  @number = ""
  # else

  # end

  @title = "Admin Dashboard"
  erb :admin_dashboard
end
