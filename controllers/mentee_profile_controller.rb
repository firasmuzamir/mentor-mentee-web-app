get "/menteeprofile" do
  redirect "/login" unless session["user_login"] == :Mentee
  @users = User.first(email: session["user_email"])
  @mentee_profile = { bio: "", errors: Hash.new { |h, k| h[k] = [] } }
  erb :menteeprofile
end

post "/menteeprofile" do
  redirect "/login" unless session["user_login"] == :Mentee

  email = session["user_email"]
  user = User.first(email: email)

  if user.nil?
    user = User.new
    user.email = email 
    #uncomment models/users.rb validate as error if not entered atm
    user.set(  
      #display_name: nil,  
      password: nil, #not secure so change later 
      #dob: nil,
      user_type: "mentee",  
      bio: nil)
    user.save
  end

  bio = params.fetch("bio", "").strip
  errors = Hash.new { |h, k| h[k] = [] }

  # Validation: check if bio is empty or too short
  if bio.empty?
    errors["bio"] << "cannot be empty."
  elsif bio.length < 10
    errors["bio"] << "must be at least 10 characters long."
  end

  if errors.empty?
    user.update(bio: bio) 
    redirect "/profile"
  else
    @mentee_profile = { bio: bio, errors: errors }
    erb :menteeprofile
  end
end

get "/navbar" do
  erb :navbar
end
