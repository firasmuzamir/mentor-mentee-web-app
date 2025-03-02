user_types = %i[Mentee Mentor Admin]

get "/profile" do
  redirect "/login" unless user_types.include?(session["user_login"])
  @user_type = session["user_login"];
  erb :profile
end
