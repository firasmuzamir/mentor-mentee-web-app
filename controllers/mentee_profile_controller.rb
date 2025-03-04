get "/menteeprofile" do
  redirect "/login" unless session["user_login"] == :Mentee
  @mentee_profile = { bio: "", errors: Hash.new { |h, k| h[k] = [] } }
  erb :menteeprofile
end

post "/menteeprofile" do
  redirect "/login" unless session["user_login"] == :Mentee

  bio = params.fetch("bio", "").strip
  errors = Hash.new { |h, k| h[k] = [] }

  # Validation: check if bio is empty or too short
  if bio.empty?
    errors["bio"] << "cannot be empty."
  elsif bio.length < 10
    errors["bio"] << "must be at least 10 characters long."
  end

  if errors.empty?
    @mentee_profile = { bio: bio, errors: errors }
    redirect "/profile"
  else
    @mentee_profile = { bio: bio, errors: errors }
    erb :menteeprofile
  end
end

get "/navbar" do
  erb :navbar
end
