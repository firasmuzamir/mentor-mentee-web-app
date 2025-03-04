get "/mentorprofile" do
  redirect "/login" unless session["user_login"] == :Mentor
  @mentor_profile = { bio: "", errors: Hash.new { |h, k| h[k] = [] } }
  erb :mentorprofile
end

post "/mentorprofile" do
  redirect "/login" unless session["user_login"] == :Mentor

  bio = params.fetch("bio", "").strip
  errors = Hash.new { |h, k| h[k] = [] }

  if bio.empty?
    errors["bio"] << "cannot be empty."
  elsif bio.length < 10
    errors["bio"] << "must be at least 10 characters long."
  end

  if errors.empty?
    # Save the bio to a database or session here if needed
    @mentor_profile = { bio: bio, errors: errors }
    redirect "/profile"
  else
    @mentor_profile = { bio: bio, errors: errors }
    erb :mentorprofile
  end
end

get "/navbar" do
  erb :navbar
end
